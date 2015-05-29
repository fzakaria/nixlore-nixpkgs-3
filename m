From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix kerberos related issues
Date: Fri, 29 May 2015 11:13:56 +0000
Message-ID: <8056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8056
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kerberos only supports berkley db 1.85, we can't use the system version

gnome-control-center requires a kerberos executable

@lethalman @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8056
base-commit: e999716d1ef25fb0927512117af8d8f32f275fe8
