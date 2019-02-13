From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall.extraCommands is not of mergeable type
Date: Wed, 13 Feb 2019 22:28:35 +0000
Message-ID: <45024.c463401564@nixpkgs.nixlore.dev>
In-Reply-To: <45024@nixpkgs.nixlore.dev>
References: <45024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45024#issuecomment-463401564
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It states it is of type `strings concatenated with "\n"`. I guess the plural s is enough of an indication that the option can be specified multiple times.
