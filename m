From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Sun, 27 Mar 2016 21:19:12 +0000
Message-ID: <13559.c202147454@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-202147454
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium is failing due to https://sourceware.org/bugzilla/show_bug.cgi?id=19542 - maybe we should use gold linker? cc @aszlig
