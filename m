From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade may change network interface naming
Date: Mon, 14 Oct 2019 06:27:37 +0000
Message-ID: <71086.c541517899@nixpkgs.nixlore.dev>
In-Reply-To: <71086@nixpkgs.nixlore.dev>
References: <71086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71086#issuecomment-541517899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if we really cared about it, we could theoretically have one release (19.09) with forcing the previous naming by default.  The main problem I see with that: it's relatively late, so I'm afraid changing back may cause also issues to some people.  A compromise approach could be to make it easily configurable and suggest setting the older scheme manually &ndash; even if just for one boot to do this procedure.
