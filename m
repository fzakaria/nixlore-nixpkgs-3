From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Thu, 13 Aug 2020 21:42:28 +0000
Message-ID: <68488.c673724959@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-673724959
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also trying to use python-xmlsec and it can't load the crypto library:
>
> ❯ python -c "import xmlsec"
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
> xmlsec.Error: (1, 'cannot load crypto library for xmlsec.')

this is the exact issue I'm getting, even with this patch
