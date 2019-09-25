From: "thundergolfer" <thundergolfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argo: 2.2.1 -> 2.3.0
Date: Wed, 25 Sep 2019 03:53:35 +0000
Message-ID: <69139.c534839769@nixpkgs.nixlore.dev>
In-Reply-To: <69139@nixpkgs.nixlore.dev>
References: <69139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69139#issuecomment-534839769
X-GitHub-Login: thundergolfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 No it ran `dep2nix`, and ran it on the correct branch. 

I've since discovered that bumping `colinmarc/hdfs` in the `Gopkg.toml` to the next commit, which no longer vendors deps, fixes the issue.

I'll stick up a PR on argoproj/argo for that, but don't know why this is happening.
