From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 16:25:11 +0000
Message-ID: <1718.c34578087@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34578087
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameshfisher: ah, right, there is the 13.10 (stable) channel and the unstable channel. I'm on the unstable channel.

Yes, channels are somewhat like branches. The 13.10 (stable) channel is built from the "release-13.10" branch, and the unstable channel is built from the "master" branch. Hydra builds the branches periodically and when all tests succeed, the channel is updated.

You can use `nixos-version` to get the git commit id of the nixpkgs sources your current system is built from.
