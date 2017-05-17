From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxHeadersCross: Remove and just use `linuxHeaders`
Date: Wed, 17 May 2017 19:28:53 +0000
Message-ID: <25866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25866
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Getting rid of `Cross` derivations, for reasons expressed in the manual. They all must go!

###### Things done

- Ensured hashes do not change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25866
base-commit: b8e80d9389d96e556dd5fb6faf207e4d82a8d263
