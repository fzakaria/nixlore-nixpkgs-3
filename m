From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add missing perl dependencies for latexindent
Date: Mon, 15 Apr 2019 22:30:02 +0000
Message-ID: <59537.c483442418@nixpkgs.nixlore.dev>
In-Reply-To: <59537@nixpkgs.nixlore.dev>
References: <59537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-483442418
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention. This was tested by running:
```
nix-shell -p "texlive.combine { inherit (texlive) scheme-minimal latexindent; }" \
  --pure --run latexindent
```
