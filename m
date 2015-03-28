From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: improve cross platform support & fix licensing issues, resolves #7013
Date: Sat, 28 Mar 2015 20:38:22 +0000
Message-ID: <7047.c87298714@nixpkgs.nixlore.dev>
In-Reply-To: <7047@nixpkgs.nixlore.dev>
References: <7047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7047#issuecomment-87298714
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt @henrytill 
Thanks for testing it.  And yeah it wouldn't be ideal to just put `isLinux` before other arguments so I'll look into it and find a cleaner way to do it.  It will probably be a bit more complicated to do it cleanly, but that is ok.  I will also disable libmodplug for darwin and add it to the list of things to fix.
