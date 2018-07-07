From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice ignores /etc/libreoffice/sofficerc
Date: Sat, 07 Jul 2018 10:01:34 +0000
Message-ID: <43099.c403204275@nixpkgs.nixlore.dev>
In-Reply-To: <43099@nixpkgs.nixlore.dev>
References: <43099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43099#issuecomment-403204275
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works:
```
scalc -env:INIFILENAME=file:///etc/libreoffice/sofficerc
```

So always ```sofficerc```.
