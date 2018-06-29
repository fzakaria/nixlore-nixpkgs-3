From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 29 Jun 2018 13:07:57 +0000
Message-ID: <41894.c401348957@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-401348957
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "python-dateutil: 1.5 -> 2.7.3" commit 07679a9 broke `khal` as well:
```
Processing ./khal-0.9.9-py3-none-any.whl
Collecting python-dateutil<=2.6.1 (from khal==0.9.9)
  Could not find a version that satisfies the requirement python-dateutil<=2.6.1 (from khal==0.9.9) (from versions: )
No matching distribution found for python-dateutil<=2.6.1 (from khal==0.9.9)
builder for '/nix/store/ln6clsi7qpfa90kr054lrlf9lm33qlkx-khal-0.9.9.drv' failed with exit code 1
```
