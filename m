From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.yq: init at 2.10.0
Date: Tue, 28 Jan 2020 18:10:28 +0000
Message-ID: <78696.c579381891@nixpkgs.nixlore.dev>
In-Reply-To: <78696@nixpkgs.nixlore.dev>
References: <78696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78696#issuecomment-579381891
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I started to generate Nix expressions for a large number of modules, and the name of the input file (where the modules were listed) suggested that these are python modules for import and not commandline tools. I will have to review the entire list, since in another PR I mentioned powerline-shell which is also a commandline tool so should go into tools instead.
