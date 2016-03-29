From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add darwin support
Date: Tue, 29 Mar 2016 15:18:01 +0000
Message-ID: <14284.c202948984@nixpkgs.nixlore.dev>
In-Reply-To: <14284@nixpkgs.nixlore.dev>
References: <14284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14284#issuecomment-202948984
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, I think the evaluation issues are real; i'll clear those up.

I'm not sure what to do about libX11 not building on darwin; I noticed that, and so this patch is based on the latest nixpkgs-unstable instead, where libX11 does build.
