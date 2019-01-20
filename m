From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump django-contrib, django-hijack, django-hijack-admin
Date: Sun, 20 Jan 2019 13:21:30 +0000
Message-ID: <54328.c455866113@nixpkgs.nixlore.dev>
In-Reply-To: <54328@nixpkgs.nixlore.dev>
References: <54328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54328#issuecomment-455866113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle The packages' attribute names use `_`, not `-`. Please correct the commit messages.

@GrahamcOfBorg build python2.pkgs.django_compat python2.pkgs.django_hijack python2.pkgs.django_hijack_admin python3.pkgs.django_compat python3.pkgs.django_hijack python3.pkgs.django_hijack_admin
