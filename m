From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: backintime-qt4 DBusException
Date: Thu, 09 Jul 2015 12:05:46 +0000
Message-ID: <8348.c119932500@nixpkgs.nixlore.dev>
In-Reply-To: <8348@nixpkgs.nixlore.dev>
References: <8348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8348#issuecomment-119932500
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...its strange: if `backintime-qt4` is listed in `environment.systemPackages` then the error occurs, even if I do `nix-shell --pure -p backintime-qt4`. Removing the package from `environment.systemPackages` solves the problem. Why?
