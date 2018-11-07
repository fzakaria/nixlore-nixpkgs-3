From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-esr-60: 60.2.2 -> 60.3.0 [critical security fixes]
Date: Wed, 07 Nov 2018 09:18:26 +0000
Message-ID: <49690.c436557431@nixpkgs.nixlore.dev>
In-Reply-To: <49690@nixpkgs.nixlore.dev>
References: <49690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49690#issuecomment-436557431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49690&attempt_id=c6b024a1-2cb2-41b2-87f3-9be4ee12cc27)

The following builds were skipped because they don't evaluate on x86_64-linux: firefoxPackages.firefox-esr

Partial log (click to expand)
```
Cannot nix-instantiate `firefoxPackages.firefox-esr' because:
error: attribute 'firefox-esr' in selection path 'firefoxPackages.firefox-esr' not found

```
