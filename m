From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deployment.autoLuks deprecation
Date: Thu, 14 May 2020 16:09:42 +0000
Message-ID: <62211.c628735378@nixpkgs.nixlore.dev>
In-Reply-To: <62211@nixpkgs.nixlore.dev>
References: <62211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62211#issuecomment-628735378
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from the very sparse feedback even after the "auto-close" of https://github.com/NixOS/nixops/pull/1156#issuecomment-605339705 end of march, and from the fact this whole thing was interesting for the upgrade to NixOS 19.03, we can probably safely close this.

Given NixOS 18.09 got out of support in April 2019, and pre-19.03 machines have been running with an unsupported version for over a year, we can assume people found workarounds, or just don't ever update, at least it's not something immediately actionable, so I'll close this for now.
