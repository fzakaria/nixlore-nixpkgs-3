From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Identifies the snippet that failed
Date: Mon, 06 Aug 2018 01:53:01 +0000
Message-ID: <44526.c410567512@nixpkgs.nixlore.dev>
In-Reply-To: <44526@nixpkgs.nixlore.dev>
References: <44526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44526#issuecomment-410567512
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Prepend the snippet name to every message

Unless I'm mistaken, this is *hard* to do right within bash. One of the issue is the way stdin and stderr will be interleaved, without guarantee about there being a newline! Though I must say, it would look fine if it was implemented that way.
