From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-raster: Improve django version support
Date: Mon, 01 Oct 2018 16:20:12 +0000
Message-ID: <47484.c425969672@nixpkgs.nixlore.dev>
In-Reply-To: <47484@nixpkgs.nixlore.dev>
References: <47484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47484#issuecomment-425969672
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I have updated to throw an exception with a proper error message if django is too old.
