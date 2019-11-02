From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix sage dependencies
Date: Sat, 02 Nov 2019 09:46:13 +0000
Message-ID: <72357.c549028113@nixpkgs.nixlore.dev>
In-Reply-To: <72357@nixpkgs.nixlore.dev>
References: <72357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72357#issuecomment-549028113
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there are still some other issues that I'm currently tracking down. The recent python updates had an unusually big fallout.

I think this is good to be merged anyhow, since it at least fixes the sagelib build (although not the testsuite).
