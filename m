From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: create mono4 & mono5 aliases and fix gtk-sharp/pdfmod builds
Date: Wed, 02 May 2018 21:28:06 +0000
Message-ID: <39886.c386127156@nixpkgs.nixlore.dev>
In-Reply-To: <39886@nixpkgs.nixlore.dev>
References: <39886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39886#issuecomment-386127156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39886&attempt_id=3cffe59e-be46-4a54-827f-d13ec9a815ca)

Attempted: mono

Partial log (click to expand)
```
these paths will be fetched (79.31 MiB download, 324.28 MiB unpacked):
  /nix/store/b5g96g84fxmzhki8dn7lyxmip5bdfnms-libungif-4.1.4
  /nix/store/hr117r2m67rr1zm1lih6bmympgk0yc0k-libexif-0.6.21
  /nix/store/pdlpbpzwcl9wx5b7803w2kws06v50wp5-libgdiplus-2.10.9
  /nix/store/xsrnra6m2iq7y976nh772myncgn13j56-mono-5.8.0.108
copying path '/nix/store/hr117r2m67rr1zm1lih6bmympgk0yc0k-libexif-0.6.21' from 'https://cache.nixos.org'...
copying path '/nix/store/b5g96g84fxmzhki8dn7lyxmip5bdfnms-libungif-4.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pdlpbpzwcl9wx5b7803w2kws06v50wp5-libgdiplus-2.10.9' from 'https://cache.nixos.org'...
copying path '/nix/store/xsrnra6m2iq7y976nh772myncgn13j56-mono-5.8.0.108' from 'https://cache.nixos.org'...
/nix/store/xsrnra6m2iq7y976nh772myncgn13j56-mono-5.8.0.108
```
