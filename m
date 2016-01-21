From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] IHaskell: remove un-needed inherit
Date: Thu, 21 Jan 2016 22:25:45 +0000
Message-ID: <12528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12528
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit statement not required and in fact breaks the service. Tested on NixOS: `16.03.git.148396cM (Emu)`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12528
base-commit: b39c51a362fedfcb390a28f9f78f17f38a2f949d
