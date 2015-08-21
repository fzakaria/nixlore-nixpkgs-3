From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools spams the logs
Date: Fri, 21 Aug 2015 09:09:20 +0000
Message-ID: <9262.c133343854@nixpkgs.nixlore.dev>
In-Reply-To: <9262@nixpkgs.nixlore.dev>
References: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-133343854
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer _not_ having `/etc/release` or `/etc/nixos-release`, since we already have `/etc/os-release` which is supposed to be standard. I'm guessing it shouldn't be too hard to patch open-vm-tools to use `/etc/os-release`, and that would benefit other distros as well.
