From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 17:33:15 +0000
Message-ID: <44408.c410323818@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410323818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=4ce40c49-b1c5-4451-852b-506420a6aace)

Attempted: actdiag, blockdiag, nwdiag, seqdiag

Partial log (click to expand)
```
these paths will be fetched (4.07 MiB download, 16.32 MiB unpacked):
  /nix/store/bqmvsj2dh9qq3cw7l1vi3f6dxmxcgdxd-python3.6-nwdiag-1.0.4
  /nix/store/fk9iijwrziw42n983d02wyhr6kzcd4qs-python3.6-seqdiag-0.9.6
copying path '/nix/store/bqmvsj2dh9qq3cw7l1vi3f6dxmxcgdxd-python3.6-nwdiag-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fk9iijwrziw42n983d02wyhr6kzcd4qs-python3.6-seqdiag-0.9.6' from 'https://cache.nixos.org'...
/nix/store/9afwxqphrnywvzchd6zab7m0gbwks6w0-python3.6-actdiag-0.5.4
/nix/store/w993i6pqb3ydp2jrb2nrzdxa7hihp8rl-python3.6-blockdiag-1.5.3
/nix/store/bqmvsj2dh9qq3cw7l1vi3f6dxmxcgdxd-python3.6-nwdiag-1.0.4
/nix/store/fk9iijwrziw42n983d02wyhr6kzcd4qs-python3.6-seqdiag-0.9.6
```
