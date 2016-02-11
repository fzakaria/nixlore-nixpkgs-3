From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: 1.5.3 -> 1.6.1
Date: Thu, 11 Feb 2016 16:01:17 +0000
Message-ID: <12741.c182934248@nixpkgs.nixlore.dev>
In-Reply-To: <12741@nixpkgs.nixlore.dev>
References: <12741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12741#issuecomment-182934248
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the failure was due to the monotoneViz package which isn't in nixpkgs anymore :)
Is it possible to re-trigger a travis test to see if something else fails ?
