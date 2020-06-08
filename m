From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 0.6.10 -> 0.6.11
Date: Mon, 08 Jun 2020 06:47:54 +0000
Message-ID: <88230.c640403579@nixpkgs.nixlore.dev>
In-Reply-To: <88230@nixpkgs.nixlore.dev>
References: <88230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88230#issuecomment-640403579
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something seems wrong with the withGstreamer options. Media that requires gstreamer error's out.

Works perfectly fine here with a bunch of FLAC files (on nixos) and strawberry confirms it's using gstreamer. @tomberek , do you have a sample file? Are you on nixos or something else? In case of the latter, what?
