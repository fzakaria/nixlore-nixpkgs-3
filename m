From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: make curl wrappers optional
Date: Thu, 18 Dec 2014 08:15:04 +0000
Message-ID: <5383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5383
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cURL wrappers are experimental and break any application/library
that rely on $http_response_header

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5383
base-commit: 1fde0738ca9b4ca6148f97dd4233b0ecd0ac551a
