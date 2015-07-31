From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccache: set attribute isGNU = true
Date: Fri, 31 Jul 2015 14:03:10 +0000
Message-ID: <9066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9066
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`isGNU` attribute for ccache compiler wrappers was not set. Default value `false` was used. So it failed some checks. For example, #9022

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9066
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
