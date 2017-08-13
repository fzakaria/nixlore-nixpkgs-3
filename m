From: "RocketPuppy" <RocketPuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Literate: init at 2017-05-28
Date: Sun, 13 Aug 2017 15:22:31 +0000
Message-ID: <28224.c322048350@nixpkgs.nixlore.dev>
In-Reply-To: <28224@nixpkgs.nixlore.dev>
References: <28224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28224#issuecomment-322048350
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd that Travis reported a bad sha for the download `1dz5ifbkmwmah6s6s7ai8g9py9x3lk9fa1d5f4mwz6ng7qsfz7ci`, but that sha worked just fine locally. I tried the sha that Travis wanted as well, `094lramvacarzj8443ns18zyv7dxnivwi7kdk5xi5r2z4gx338iq` which also worked locally. I wonder if it is related to the git submodule?

I've updated the sha and repushed.
