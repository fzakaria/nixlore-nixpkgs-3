From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.42.0 -> 0.44.0
Date: Tue, 29 Dec 2026 16:49:26 +0000
Message-ID: <608794.r6548214733@nixpkgs.nixlore.dev>
In-Reply-To: <608794@nixpkgs.nixlore.dev>
References: <608794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608794#pullrequestreview-6548214733
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before :
```sh
/nix/store/10fgjy8x5yiy6kjdmwlhdg9nzcd1gp5b-cook-cli-0.42.0/bin/cook server
```
https://github.com/user-attachments/assets/4adea3fb-da9e-4443-911f-3d21c996bd96

After :
```sh
/nix/store/v85lc9r02x7n1ddkihs4hdbwbq2j11mc-cook-cli-0.44.0/bin/cook server
```
https://github.com/user-attachments/assets/eb01cec2-40ad-41bf-a5ec-fa6d99ea580e

This fix is included in the 0.44.0 version

---

Everything i tested seems to work well

The releases notes of [`0.43.0`](https://github.com/cooklang/cookcli/releases/tag/v0.43.0), [`0.43.1`](https://github.com/cooklang/cookcli/releases/tag/v0.43.1) and [`0.44.0`](https://github.com/cooklang/cookcli/releases/tag/v0.44.0) seems not to mention things that could break stuff

So, LGTM

@NixOS/nixpkgs-merge-bot merge

Thanks, nice bots
