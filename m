From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could `services.xserver.xkboptions` be a list not a string?
Date: Thu, 15 Sep 2016 23:02:11 +0000
Message-ID: <18646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18646
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a dell as my personal latop, and a mac book pro for work, and I want to exchange option/command key only on the mbp. If this nixos option was a list which was then comma-separated, this would be trivial, since the module system would be able to combine `xkboptions` for me.

I'd make this change myself, but I'm a bit busy ATM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18646
