From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 00:58:18 +0000
Message-ID: <51091.c441857389@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441857389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=f6e4efee-e507-4a3c-beab-047188a4b2ed)

Attempted: nixosTests.elk

The following builds were skipped because they don't evaluate on x86_64-darwin: nixosTests.owncload

Partial log (click to expand)
```
Cannot nix-instantiate `nixosTests.owncload' because:
error: attribute 'owncload' in selection path 'nixosTests.owncload' not found

```
