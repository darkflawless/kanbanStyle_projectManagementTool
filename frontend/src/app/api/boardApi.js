export function createBoardApi(httpClient) {
  return {
    async getMyBoards() {
      return httpClient.request("/api/boards");
    },

    async createBoard(name) {
      return httpClient.request("/api/boards", {
        method: "POST",
        json: true,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ name })
      });
    },

    async addMemberByUsername(boardId, username) {
      return httpClient.request(`/api/boards/${boardId}/members`, {
        method: "POST",
        json: true,
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ username, role: "MEMBER" })
      });
    }
  };
}
