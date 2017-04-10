From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Mon, 10 Apr 2017 01:01:14 +0000
Message-ID: <24648.c292826886@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-292826886
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concerning the point about php-embed, there was a comment in the derivation code that said that uWSGI needed php to contain the configure paths.  I have built uwsgi with php using my patch, and am running it without any problems, so perhaps it is no longer the case that uWSGI needs the configure info.
