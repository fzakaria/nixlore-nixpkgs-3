From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output indices
Date: Mon, 19 Sep 2016 13:43:43 +0000
Message-ID: <18760.c247996636@nixpkgs.nixlore.dev>
In-Reply-To: <18760@nixpkgs.nixlore.dev>
References: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760#issuecomment-247996636
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might pay to make a few aspects of it overridable, so that people can suppress annoying binaries from the index for packages that have a ton of annoyingly named stuff, or binaries in unexpected locations, or only want to advertise a handful of standard things.
