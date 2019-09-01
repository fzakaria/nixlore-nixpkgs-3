From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Virtual machines fail to start.
Date: Sun, 01 Sep 2019 18:42:14 +0000
Message-ID: <65564.c526943345@nixpkgs.nixlore.dev>
In-Reply-To: <65564@nixpkgs.nixlore.dev>
References: <65564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65564#issuecomment-526943345
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, without hardening the VM GUI starts fine.

I also noticed that wrapping `VirtualBoxVM` doesn't make a difference without hardening, because the `VirtualBox` binary seems to start the VM's without invoking `VirtualBoxVM` itself.
