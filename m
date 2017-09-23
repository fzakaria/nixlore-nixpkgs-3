From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sat, 23 Sep 2017 04:42:47 +0000
Message-ID: <29675.c331610322@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331610322
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get the nixpkgs version by running the command it said in the issue template, i.e. `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`. (Unless of course you mean you're not asking a question and that command just outputted `?`.)

For oraclejdk8 144 in NixOS 17.03, try putting the contents of the following comment's code block in your `configuration.nix`: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325849172. (Of course, without the first `{` line and last `}` line.) I haven't tested that all however!
