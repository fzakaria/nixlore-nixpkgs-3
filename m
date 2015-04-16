From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run setup.py; getting "Permission denied" error
Date: Thu, 16 Apr 2015 17:51:58 +0000
Message-ID: <7088.c93801180@nixpkgs.nixlore.dev>
In-Reply-To: <7088@nixpkgs.nixlore.dev>
References: <7088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7088#issuecomment-93801180
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson we already have uwsgi package which apparently doesn't use typical `setup.py` installations: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/uwsgi/default.nix
