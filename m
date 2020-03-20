From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Fri, 20 Mar 2020 00:18:19 +0000
Message-ID: <77383.c601474636@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-601474636
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks for looking into this peculiar piece of software. I've added a simple test, though I can't get it to run on my system (even though in libvirt qemu almost identical configuration works fine), investigating. Anyway there's not much to test (without using something like Selenium) besides the service successfully starting.

Please let me know what to do to make this easier. I can provide access to a VM where this is deployed to anyone interested, just send me your ssh key over IRC (my nick is b42). If this turns out to be difficult I agree we can move this to NUR for the time being.
