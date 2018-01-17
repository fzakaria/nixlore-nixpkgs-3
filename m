From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Wed, 17 Jan 2018 01:03:07 +0000
Message-ID: <33956.c358160080@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-358160080
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I needed an extended version of patchShebangs (called substitute-paths) to package Blast+, and faced with this issue I have chosen to use build platform tools during the build, and switch them for host platform tools after the install phase. The details are in #33961.

awesome, I'll take a look! Thanks!
