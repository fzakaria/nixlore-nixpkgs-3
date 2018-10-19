From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Fri, 19 Oct 2018 16:57:30 +0000
Message-ID: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update.

###### Things done

- [X] Cleanup looked a bit scary, so I built all `firefoxPackages` and they still build fine.
- [X] `firefox` and both `tor-browser*` outputs still work as before.

`tor-browser-bundle` is likely to need changes after this.

/cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48715
base-commit: 467c459b9e907a397606857a671ba5c9867cfaad
