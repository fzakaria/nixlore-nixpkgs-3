From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] mu: fix build for `withMug = true`
Date: Mon, 22 Oct 2018 20:04:57 +0000
Message-ID: <48830.c431963239@nixpkgs.nixlore.dev>
In-Reply-To: <48830@nixpkgs.nixlore.dev>
References: <48830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48830#issuecomment-431963239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48830&attempt_id=fcc5443e-0354-4140-85f2-8e3b531f1633)

Attempted: mu

Partial log (click to expand)
```
these paths will be fetched (1.34 MiB download, 5.46 MiB unpacked):
  /nix/store/b68axzm78wbkwysjx9rwbll4hmpw2hwj-mu-1.0
  /nix/store/ii62vnbpdg90vkarv1mgyi8v500ssj3i-xapian-1.4.7
  /nix/store/nd6r6wxihq1dc0g7j43mfvaws4fi9fs7-gmime-2.6.23
copying path '/nix/store/nd6r6wxihq1dc0g7j43mfvaws4fi9fs7-gmime-2.6.23' from 'https://cache.nixos.org'...
copying path '/nix/store/ii62vnbpdg90vkarv1mgyi8v500ssj3i-xapian-1.4.7' from 'https://cache.nixos.org'...
copying path '/nix/store/b68axzm78wbkwysjx9rwbll4hmpw2hwj-mu-1.0' from 'https://cache.nixos.org'...
/nix/store/b68axzm78wbkwysjx9rwbll4hmpw2hwj-mu-1.0
```
