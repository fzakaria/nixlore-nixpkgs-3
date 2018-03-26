From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Mon, 26 Mar 2018 08:20:23 +0000
Message-ID: <37840.c376084084@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376084084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to have one set of packages would be to explicit: for example having an attribute called `kill`.
Otherwise we would run into problems when somebody is using `${unixtools}/bin/nsenter` which would evaluate on macOS, but not work at runtime.
