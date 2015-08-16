From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make services.smartd much more helpful
Date: Sun, 16 Aug 2015 17:41:43 +0000
Message-ID: <9280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9280
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it generates notifications for auto-detected devices as well as
for explicitly configured ones, sends well formed e-mails and supports
immediate `wall` and `xmessage` notifications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9280
base-commit: 1d35d31a2fe2c48918fd42f65a21fe0464b93a3e
