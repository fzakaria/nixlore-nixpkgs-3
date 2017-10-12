From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Thu, 12 Oct 2017 14:35:31 +0000
Message-ID: <30332.c336156666@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-336156666
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ciil 
I can't reproduce your problem. How do you evaluate? What version of nix?
Can you also try
```
nix-shell -p "texlive.combine { inherit (texlive) scheme-full; }"
```
