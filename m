From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Fri, 15 Jan 2016 11:51:09 +0000
Message-ID: <10950.c171942213@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-171942213
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The last patch alone fixes the issue with steam not starting.
- VVVVVV runs fine.
- Steam crashes when I try to add another library folder with a segfault.
- I don't have any sound because pulseaudio denies a connection but I think that's another unrelated problem
- I will try more games as I download them.
- I have a decent collection of humblebundle titles. If you know any troublemakers from there, I will try them.

**edit:** 
- I have  enableTextureFloats = true; for my mesa, so I got OpenGL 3.
