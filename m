From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Tue, 24 Apr 2018 19:22:08 +0000
Message-ID: <38822.c384049743@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-384049743
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok removed all of the unix-tools stuff. Right now this PR is just adding two attribute sets "openbsd" and "netbsd".  Eventually this will replace some of the old BSD type stuff. Now nothing will change (outside netbsd & openbsd). Will follow Hydra results.

@GrahamcOfBorg eval
