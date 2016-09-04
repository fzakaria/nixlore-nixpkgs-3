From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a NixOS module for Prometheus
Date: Sun, 04 Sep 2016 13:26:02 +0000
Message-ID: <8216.c244603440@nixpkgs.nixlore.dev>
In-Reply-To: <8216@nixpkgs.nixlore.dev>
References: <8216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8216#issuecomment-244603440
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'd like to re-open this.

@lethalman This isn't actually as elaborate as it seems - it's a nixos-module typing for the yaml format. There's precedent for this style, e.g. jenkins job builder, gitlab, kibana, kubernetes, influx, uswgi, and some others, didn't investigate deeply.

IMO this is good to include after some more testing. @lethalman, @joachifm any objections to me reviving this work?
