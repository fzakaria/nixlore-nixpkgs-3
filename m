From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add qpid v0.24
Date: Mon, 28 Oct 2013 13:22:57 +0000
Message-ID: <1134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1134
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It includes both the broker and the C++ client lib. I had to do some hacks to
prevent the installer from putting things outside $out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1134
base-commit: f4aaced654579a3e795793189558302daca95ccb
