From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Thu, 26 Apr 2018 09:25:58 +0000
Message-ID: <39255.c384574376@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-384574376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as the commit 9691c194 (which introduces variadic function support for `dlib.find_{max,min}_global`) causes the segmentation fault.

However I don't know enough about our current Python setup in `nixpkgs` and this is obviously related to nixpkgs, so it would be indeed quite helpful if @FRidh or @dotlambda could continue investigating :-)
