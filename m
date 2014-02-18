From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Added makeSymlinks function
Date: Tue, 18 Feb 2014 18:51:20 +0000
Message-ID: <1772.c35418959@nixpkgs.nixlore.dev>
In-Reply-To: <1772@nixpkgs.nixlore.dev>
References: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772#issuecomment-35418959
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, my point is that it seems like it might a good idea to re-use one of those existing functions instead of re-implementing yet another one like them. Wouldn't it be quite easy to wrap the `lnDir` program to accept the kind of API you need?
