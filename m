From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 03 Nov 2013 00:34:26 +0000
Message-ID: <1119.c27636056@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27636056
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, thanks for the explanation. That makes sense.

I want to spend the necessary time to upgrade to virt-manager 0.10.0. I'd like to work with you, if you would like. For now, I'll check out your branch and see if I can reproduce your issue.

Update:
I checked out your branch and tried to install your "lib-virt-0.10.0" package. I encountered a similar error to what you describe, which is related to "LibvirtGLib".

This is my first work with making a Nix package. Why did you stop here?
