From: "madsamjp" <madsamjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Mon, 19 Jan 2026 22:34:10 +0000
Message-ID: <43652.c3770323759@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-3770323759
X-GitHub-Login: madsamjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also noticed this in the latest version of Nixos (25.11). Reboot seems to be the only way to fix. Cant find how to kill the root-login process (mentioned previously). Guess we need to be careful now to not restart a container with a root-login session active.
