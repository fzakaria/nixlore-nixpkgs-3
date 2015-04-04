From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Sat, 04 Apr 2015 04:45:56 +0000
Message-ID: <7160.c89503608@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-89503608
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt
I updated the commit, this should fix the darwin work-arounds and now it will work for versions < 0.9

@vcunat
Yeah, kinda, the only disadvantage to not maintaining "full" older versions is the changes the the cli syntax, otherwise you aren't losing any features.  Programs that link against ffmpeg don't use the extra features, I have included all the features that they do use though.
