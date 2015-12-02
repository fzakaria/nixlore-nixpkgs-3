From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 19:41:25 +0000
Message-ID: <11408.c161410637@nixpkgs.nixlore.dev>
In-Reply-To: <11408@nixpkgs.nixlore.dev>
References: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408#issuecomment-161410637
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ruled out `autoStart = true` having anything to do with it. It seems that containers simply work fine in a VM, but fail on a physical machine.
