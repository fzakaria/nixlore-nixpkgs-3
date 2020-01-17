From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Fri, 17 Jan 2020 22:40:06 +0000
Message-ID: <77952.c575822789@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-575822789
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question to @grahamc: Is it possible to build a Linux docker image on macOS by doing it inside a Linux qemu VM? Because then this assertion might prevent people from doing that.

Edit: `vmTools.runInLinuxVM` might be able to do that
