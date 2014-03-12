From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: shellHook, globally override prefix, so development of other packages is possible
Date: Wed, 12 Mar 2014 23:06:18 +0000
Message-ID: <1934.c37480369@nixpkgs.nixlore.dev>
In-Reply-To: <1934@nixpkgs.nixlore.dev>
References: <1934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1934#issuecomment-37480369
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain the question? When i use setuphook i usually don't want to develop only main package, but also packages it depends on. I don't want to allways write prefix, so this helps me a lot and makes everything automagically work, but well yeah with a cost, different distutils-cfg for every package. So don't merge this(it doest not scale), but please merge only changes to this file: `pkgs/development/python-modules/distutils-cfg/default.nix`, so i can override distutils-cfg config entierly and make required changes in my packages to make this work :)
