From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Logstash-forwarder requires Go-1.1/1.2
Date: Tue, 29 Jul 2014 13:12:54 +0000
Message-ID: <3398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3398
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSL stuff in it doesn't work right with Go 1.3 yet.
1.2 doesn't have a derivation for darwin, so go 1.1 should work for
everyone

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3398
base-commit: 84e8983027d1403d6035174be451c595ee3ed362
