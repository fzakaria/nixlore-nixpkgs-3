From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: init at 0.9.7
Date: Fri, 20 Jul 2018 06:39:50 +0000
Message-ID: <43447.c406503909@nixpkgs.nixlore.dev>
In-Reply-To: <43447@nixpkgs.nixlore.dev>
References: <43447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43447#issuecomment-406503909
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces evaluation errors into Nixpkgs:

~~~
$ nix-env -qaP --meta --json  >/dev/null
derivation 'lollypop-portal' has invalid meta attribute 'override'
derivation 'lollypop-portal' has invalid meta attribute 'overrideDerivation'
~~~
