From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Fri, 25 Oct 2019 23:42:14 +0000
Message-ID: <71993.c546545480@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-546545480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an instance of https://github.com/NixOS/nix/pull/1085 . We probably should just disable the failing tests.
