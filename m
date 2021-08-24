From: "medienlampe" <medienlampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Tue, 24 Aug 2021 13:56:59 +0000
Message-ID: <58273.c904665893@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-904665893
X-GitHub-Login: medienlampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I stopped slack, removed the cache directory: `~/snap/slack/common/.cache`, and launched slack again. Everything is back to normal.

I encountered this issue today, too.
Also with Slack installed as Snap (v4.19.2) on an Ubuntu 20.04 LTS.

@ahmad-elkomey: Deleting the cache directory did the trick for me. Thanks for sharing!
