From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Mon, 06 Mar 2017 15:26:23 +0000
Message-ID: <22096.r25275748@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096#pullrequestreview-25275748
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, can you show an example of what this looks like during a rebuild?

I also wonder what it'll take to backport this to ancient versions of NixOS, but this isn't any reason to _not_ do this.
