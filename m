From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave browser does not start
Date: Wed, 27 Feb 2019 22:11:44 +0000
Message-ID: <56431.c468051502@nixpkgs.nixlore.dev>
In-Reply-To: <56431@nixpkgs.nixlore.dev>
References: <56431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56431#issuecomment-468051502
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. Reinstalled from configuration.nix did not work and install into nix-shell no difference either:
```
$ nix-shell '<nixpkgs>' -i brave --verbose --pure
.... # a lot of out put from installation
$ brave
Trace/breakpoint trap
```
I'm total Nix noob so I'm not sure how to troubleshoot this further and I'm not sure what you mean by

> Try using the `nix-shell` verbosity options to troubleshoot further.

Thanks for your help
