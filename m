From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Fri, 17 Jan 2020 23:02:39 +0000
Message-ID: <77952.c575828056@nixpkgs.nixlore.dev>
In-Reply-To: <77952@nixpkgs.nixlore.dev>
References: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952#issuecomment-575828056
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you change this from buildPlatform to hostPlatform, it should allow you to still cross compile a kernel from macOS to Linux and put it in a Docker image.
