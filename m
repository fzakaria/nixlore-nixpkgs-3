From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmate: 1.8.10 -> 2.2.0
Date: Sat, 09 Jan 2016 02:08:37 +0000
Message-ID: <12256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12256
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additional changes:
- tmate now depends on external libmsgpack and libssh
- postPatch is no longer useful as it applied to embedded msgpack
- regular automake can now be used

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12256
base-commit: 542906a29be210ba707edcbb479900b79993fa2a
