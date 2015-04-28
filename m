From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 15:00:54 +0000
Message-ID: <7611.c97095653@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97095653
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Now, the shell's prompt should say `[nix-shell:~]$`, but it does not. Clearly, you are not inside of a proper nix-shell environment at that point. What shell do you use? `bash`?
