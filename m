From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn-all-fast-export: update patch
Date: Wed, 28 Mar 2018 11:06:49 +0000
Message-ID: <37951.c376848521@nixpkgs.nixlore.dev>
In-Reply-To: <37951@nixpkgs.nixlore.dev>
References: <37951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37951#issuecomment-376848521
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure seems to be due to a dependency currently failing.

As darwin [previously worked](https://github.com/NixOS/nixpkgs/pull/34684#issuecomment-363950174), I'd suggest to keep `meta.platforms` as it is.
