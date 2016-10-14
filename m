From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysaml depends on pythonFull?
Date: Fri, 14 Oct 2016 07:53:23 +0000
Message-ID: <19225.c253733414@nixpkgs.nixlore.dev>
In-Reply-To: <19225@nixpkgs.nixlore.dev>
References: <19225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19225#issuecomment-253733414
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p pythonPackages.pysaml2 -I nixpkgs=. --run "python -c 'import saml2.server'"
```

works on staging since #19309 was merged.
