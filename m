From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reverse proxy nixos module for nginx
Date: Tue, 24 Nov 2015 05:16:34 +0000
Message-ID: <9693.c159151740@nixpkgs.nixlore.dev>
In-Reply-To: <9693@nixpkgs.nixlore.dev>
References: <9693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9693#issuecomment-159151740
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks quite useful. If @ts468 doesn't fix this up in the next week or two, I can fix this up for them and maybe in another PR also add an option for serving static files from a directory if available ([example of a config that could use this here](https://github.com/trishume/nixfiles/blob/master/rate-with-science.nix#L87)).
