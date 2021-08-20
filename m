From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.yapf fails on Darwin (nixpkgs-18.09-darwin)
Date: Fri, 20 Aug 2021 04:40:24 +0000
Message-ID: <55752.c902425749@nixpkgs.nixlore.dev>
In-Reply-To: <55752@nixpkgs.nixlore.dev>
References: <55752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55752#issuecomment-902425749
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be closed:

```
$ nix-shell -p python3Packages.yapf
these paths will be fetched (0.20 MiB download, 1.37 MiB unpacked):
  /nix/store/35s9kqnljjw4wcsr06i7dnxmxb0k5s60-python3.8-yapf-0.31.0
copying path '/nix/store/35s9kqnljjw4wcsr06i7dnxmxb0k5s60-python3.8-yapf-0.31.0' from 'https://cache.nixos.org'...
```
