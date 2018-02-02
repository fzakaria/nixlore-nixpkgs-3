From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Fri, 02 Feb 2018 19:33:46 +0000
Message-ID: <33371.c362683926@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-362683926
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to be able to run flatpak flawlessly with your commits (not sure whether there was an update to them since, I usually just use current trunk with some cherry-picked commits, like yours) but for quite some time now I only get `error: Failed to execute child process ?bwrap? (No such file or directory)` when I try to do `flatpak run` with any package (install, remote-add works just fine). I've even tried deleting the whole flatpak directory in /var but it didn't help either. Can I help somehow, any useful logs I'm supposed to post?
