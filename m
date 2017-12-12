From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 18:19:05 +0000
Message-ID: <32602.c351139718@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#issuecomment-351139718
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for python3Packages.oslo-config i get
```
error: invalid command 'bdist_wheel'
```
however the package is building for `python2`. @FRidh you had similar issues before? i tried to put wheel in every `*Inputs` list without success.
