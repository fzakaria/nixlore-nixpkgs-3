From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipmiview: KVM console doesn't work
Date: Fri, 16 Jun 2017 13:46:05 +0000
Message-ID: <26650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26650
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant discussion: https://github.com/NixOS/nixpkgs/pull/26337

I never managed to fix it, but the idea was to set LD_LIBRARY_PATH to $out (or other paths if that's insufficient)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26650
