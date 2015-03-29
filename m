From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sun, 29 Mar 2015 13:30:59 +0000
Message-ID: <7047.c87413578@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87413578
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I added the darwin flag for libmodplug, that's what I thought you meant, I'll fix the build input.  I was wondering if it wasn't cmake and that it was another linking issue, just wasn't sure since they were all using cmake with the recent issues.  I will add these corrections and hopefully it will build successfully now.  I make sure that the other PR's are merged first too since they are dependent.
