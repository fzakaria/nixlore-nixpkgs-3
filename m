From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Travis tests are failing due to xen not working on i686
Date: Thu, 23 Mar 2017 23:30:13 +0000
Message-ID: <23690.c288891279@nixpkgs.nixlore.dev>
In-Reply-To: <23690@nixpkgs.nixlore.dev>
References: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690#issuecomment-288891279
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, actually, this is just a bug I introduced with `916fa0a6102a75325dbc3ffca5e88ec435aeffa4`.

Merge https://github.com/oxij/nixpkgs/tree/nixos/xen-oops to fix.
