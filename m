From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruamel: moved from bitbucket to sourceforge
Date: Tue, 18 Feb 2020 03:36:01 +0000
Message-ID: <80400.r360053642@nixpkgs.nixlore.dev>
In-Reply-To: <80400@nixpkgs.nixlore.dev>
References: <80400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80400#pullrequestreview-360053642
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This probably should go to the `staging` branch given the number of unfortunate rebuilds, but otherwise LGTM.  Thanks for the fix!

(Well, maybe not, since most of the rebuilds are probably cheap-to-rebuild python packages, and there's literally no diff here in the src input hash.  I'll let a maintainer make the call.)
