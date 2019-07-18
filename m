From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Support SMTP without pw in the store
Date: Thu, 18 Jul 2019 15:32:59 +0000
Message-ID: <64741.c512867718@nixpkgs.nixlore.dev>
In-Reply-To: <64741@nixpkgs.nixlore.dev>
References: <64741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64741#issuecomment-512867718
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @aanderse @dasJ As it currently stands, we'll switch to a [different library](https://github.com/spf13/viper) for config file handling rather sooner than later since the one we're using currently (`go-ini`) has issues. While it would absolutly be possible to "quickly hack something together" to load more secrets from files, I would prefer to tackle this once we got rid of `go-ini` to do it properly/for more use cases.

(I'm one of the Gitea devs)
