From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Sun, 05 Apr 2015 20:37:27 +0000
Message-ID: <7160.c89847985@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-89847985
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henrytill 
I don't think we tested 0.5 with the darwin changes since nothing builds against it (only broken packages technically do).  It probably doesn't have a `--cc=clang` option in that older version which is the reason, I'll look into it and see what I can do, but as long as 0.10+ work we should be fine.  Thanks for testing and letting me know.
