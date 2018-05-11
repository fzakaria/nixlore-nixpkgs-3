From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Fri, 11 May 2018 18:03:33 +0000
Message-ID: <39831.c388440665@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388440665
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c  You fixed this issue. However, when I run it without specifying `LC_ALL=C` I get the following.
```
(soffice:31960): Gtk-WARNING **:<time>.198: Locale not supported by C library.
        Using the fallback 'C' locale.
```
It should output *which* locale is not supported and it should also output which ones *are* to make it easy to resolve the problem.
