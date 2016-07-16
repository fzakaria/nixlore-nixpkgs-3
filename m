From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: trace warnings are impossible to find
Date: Sat, 16 Jul 2016 19:46:01 +0000
Message-ID: <17019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17019
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch`
returns
`trace: warning:X.`

for various items. 

It basically requires binary searching to find where the issue is instead of the trace to just contain a line number and column number (which is what happens with errors).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17019
