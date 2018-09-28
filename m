From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: Improve django version support
Date: Fri, 28 Sep 2018 18:23:01 +0000
Message-ID: <47484.r159972578@nixpkgs.nixlore.dev>
In-Reply-To: <47484@nixpkgs.nixlore.dev>
References: <47484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47484#pullrequestreview-159972578
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This assertion fails by default because default django is 1.11.  
I suggest you override `django = django_2_1` in `python-packages.nix`.
