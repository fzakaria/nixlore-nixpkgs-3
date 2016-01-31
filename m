From: "ntuckerxx" <ntuckerxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: ffmpeg build failure
Date: Sun, 31 Jan 2016 08:26:46 +0000
Message-ID: <10827.c177430493@nixpkgs.nixlore.dev>
In-Reply-To: <10827@nixpkgs.nixlore.dev>
References: <10827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10827#issuecomment-177430493
X-GitHub-Login: ntuckerxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I share @davidak's confusion about where my nixpkgs should be coming from.  A fresh install following the "Get Nix" instructions from the wiki set me up to install things from nixpkgs-unstable, which still has this issue.  If I switch to master I'm able to build ffmpeg.  Does it make sense that the default channel is not master?
