From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia:Bump to 358.16
Date: Thu, 14 Jan 2016 12:20:47 +0000
Message-ID: <12272.c171630268@nixpkgs.nixlore.dev>
In-Reply-To: <12272@nixpkgs.nixlore.dev>
References: <12272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12272#issuecomment-171630268
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a guess, but I think the patch prevents the kernel from getting marked as tainted by declaring the driver license as GPL. But I have no clue why you would do that.
