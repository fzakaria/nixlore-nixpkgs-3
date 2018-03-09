From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Fri, 09 Mar 2018 23:37:09 +0000
Message-ID: <36642.c371975878@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-371975878
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'll change that to `meta.platforms`.

Trying to build `pkgsi686Linux.sage` actually fails while building `gfortran6`:

```
checking for isl 0.16, 0.15 or deprecated 0.14... yes
checking for isl 0.16 or 0.15... no
configure: error
The following requested languages could not be built: fortran,c++,lto
Supported languages are: c
```
