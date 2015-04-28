From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 11:21:14 +0000
Message-ID: <7611.c97024195@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97024195
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti another data: Without the comment on `programs.bash.enableCompletion = true;`, I did a fresh install of nixos from the ISO with the same configuration file (I had to comment out the kernel 4.0 because I was installing stable). Now, this won't boot into xmonad. Now, I commented the enableCompletion line and did a `nixos-rebuild switch` and it boots into xmonad just fine. 

Is there a way to see any logs of what is happening in the system or why it failed to boot into xmonad even though the configuration explicitly said so? Perhaps that may reveal something on the failure.
