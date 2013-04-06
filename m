From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sat, 06 Apr 2013 12:21:52 +0000
Message-ID: <445.c15995281@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-15995281
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, I agree that we should use a profiled version of gcc. I don't want to make that change in this particular pull request, though, because then I'll have to rebuild the entire stdenv one more time. Personally, I'd prefer to do that once we've committed to gcc 4.8.x as our new stdenv compiler of choice.
