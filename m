From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emby: DLNA components fail to start/run
Date: Fri, 24 Mar 2017 12:45:53 +0000
Message-ID: <24093.c289013325@nixpkgs.nixlore.dev>
In-Reply-To: <24093@nixpkgs.nixlore.dev>
References: <24093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24093#issuecomment-289013325
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No response upstream yet, but I tried to reproduce the bug using a "known-good" copy of mono, so I tried it  with a few versions of the ('mono' docker image)[https://hub.docker.com/_/mono/] and all of them worked where ours does not.

So maybe this is somehow a bug in how we build mono?
