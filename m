From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Tue, 31 May 2016 17:47:19 +0000
Message-ID: <15224.c222765557@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-222765557
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the basic implication is, that any nix installed python tool that invokes things in my path can break them in case of virtualenv unless all python tools use environment isolation in all cases

also this implies that if a python3 tool invokes a python2 tool we can get funny effects unless all tools learn very specific isolation thats based on how nix splits and constructs python installations
