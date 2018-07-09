From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: use tmpfiles.d to wipe QML cache
Date: Mon, 09 Jul 2018 08:50:43 +0000
Message-ID: <43243.c403407308@nixpkgs.nixlore.dev>
In-Reply-To: <43243@nixpkgs.nixlore.dev>
References: <43243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43243#issuecomment-403407308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43243&attempt_id=6726403d-b22e-4860-94e3-7c24a64eaef1)

Attempted: sddm

Partial log (click to expand)
```
these paths will be fetched (3.36 MiB download, 4.93 MiB unpacked):
  /nix/store/90m3gv1cai6djd75hqb4487v78jscf70-sddm-0.17.0
copying path '/nix/store/90m3gv1cai6djd75hqb4487v78jscf70-sddm-0.17.0' from 'https://cache.nixos.org'...
/nix/store/90m3gv1cai6djd75hqb4487v78jscf70-sddm-0.17.0
```
