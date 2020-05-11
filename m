From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airflow: fix gunicorn path #84512
Date: Mon, 11 May 2020 19:34:23 +0000
Message-ID: <87612.c626912744@nixpkgs.nixlore.dev>
In-Reply-To: <87612@nixpkgs.nixlore.dev>
References: <87612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87612#issuecomment-626912744
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this commit  https://github.com/hardenedlinux/NSM-data-analysis/commit/15bdd42f108d56684c80a779e06da6ccff0e3059 solved the ` default_timezone =  Asia/Shanghai ` in `aircfig.cfg` no error output. but the webserver did not change the timezone. Do you have a suitable version of packages that able to running airflow with complete functions?
Sorry, I'm not an airflow user.
