From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv-3.1: make ippicv download URL consistent
Date: Mon, 23 Jan 2017 21:56:41 +0000
Message-ID: <22079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22079
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thanks for the quick merge of https://github.com/NixOS/nixpkgs/pull/22074. Could you also please merge the following patch which makes the ippicv download URL consistent with the URL defined in:

  https://github.com/opencv/opencv/blob/3.1.0/3rdparty/ippicv/downloader.cmake

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22079
base-commit: a9a5dad531012c1e09821c090394601977d6e316
