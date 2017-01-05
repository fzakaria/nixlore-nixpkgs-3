From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Thu, 05 Jan 2017 17:20:39 +0000
Message-ID: <20484.c270702047@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-270702047
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin 
There's got to be a better way to do this. Is there no way to set DYLD_FRAMEWORK_PATH at the linker level? That would make things more automatic.

I'm pretty weary of the "wrappers upon wrappers" stuff. Even if it works, I like having actual binaries in /bin/ as opposed to scripts.
