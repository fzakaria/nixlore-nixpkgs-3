From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt needs update to 5.14 and more maintainers
Date: Thu, 16 Jan 2020 15:53:48 +0000
Message-ID: <74355.c575216484@nixpkgs.nixlore.dev>
In-Reply-To: <74355@nixpkgs.nixlore.dev>
References: <74355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74355#issuecomment-575216484
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only checked out your fork of qtbase, but the version was only up to 5.9 leaving me curious how we got patches generated for newer versions?

If the patches didn't need significant changes between versions (which is pretty likely) then the contributor who updated Nixpkgs probably didn't open a pull request to my forked modules.

The problem here is that Qt 5.13 made significant changes to the build system. It will require a large effort to update the packages, possibly as much as packaging Qt in the first place. Unfortunately, I do not expect I will _ever_ have time to sit down and figure this out myself, so the packages have stagnated.
