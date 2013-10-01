From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: can not find VDPAU
Date: Tue, 01 Oct 2013 13:46:55 +0000
Message-ID: <1030.c25450149@nixpkgs.nixlore.dev>
In-Reply-To: <1030@nixpkgs.nixlore.dev>
References: <1030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1030#issuecomment-25450149
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, could it be that your env was out of sync with the system profile somehow?
Got this error as well, but didn't have the time to look further into the issue.

I think this could be an issue with `LIBVA_DRIVERS_PATH`, so I'm not sure whether it is a Chromium-specific issue.
