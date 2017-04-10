From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List of all supported video drivers?
Date: Mon, 10 Apr 2017 19:36:45 +0000
Message-ID: <24801.c293055786@nixpkgs.nixlore.dev>
In-Reply-To: <24801@nixpkgs.nixlore.dev>
References: <24801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24801#issuecomment-293055786
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that having multiple `videoDrivers` at once also doesn't always work as one might expect, in the current implementation.  There's only one `/run/opengl-drivers*` provider in one config, so you won't e.g. (fully) have unfree+free libGL in one config.
