From: "leonschoorl" <leonschoorl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to build expat
Date: Tue, 26 Nov 2019 13:51:46 +0000
Message-ID: <71075.c558637567@nixpkgs.nixlore.dev>
In-Reply-To: <71075@nixpkgs.nixlore.dev>
References: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075#issuecomment-558637567
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I hit this same issue, but instead of reporting the 404 error, nix-build reported:
```
hash mismatch in fixed-output derivation '/usr/nix/store/6mj7pwq5crlwfzp30xghjicgaj4s5q0z-CVE-2019-15903.patch':
  wanted: sha256:0lv4392ihpk71fgaf1fz03gandqkaqisal8xrzvcqnvnq4mnmwxp
  got:    sha256:0mvszmxbfzgs1d5fgpssgx8n1vcpry70d03glkp0cznpdygy0sjr
```
Is this expected behavior or a bug?
