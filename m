From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4 zip extension missing
Date: Tue, 10 Dec 2019 16:44:43 +0000
Message-ID: <75427.c564122849@nixpkgs.nixlore.dev>
In-Reply-To: <75427@nixpkgs.nixlore.dev>
References: <75427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75427#issuecomment-564122849
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.php.net/manual/en/migration74.other-changes.php#migration74.other-changes.pkg-config mentions:

> Zip:
> --with-libzip has been removed.
> --enable-zip becomes --with-zip .

so perhaps using `--with-zip` for 7.4 would be sufficient?
