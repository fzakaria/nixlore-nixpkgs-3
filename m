From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default NixOS VM Running Out of Memory
Date: Thu, 16 Feb 2017 10:06:03 +0000
Message-ID: <22696.c280287985@nixpkgs.nixlore.dev>
In-Reply-To: <22696@nixpkgs.nixlore.dev>
References: <22696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22696#issuecomment-280287985
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rsynnest a Live CD should not alter the HDD. you can't just automatically create a 1 GB partition on a Windows install.

If you have already a swap partition, you could mount that. Would it be ok to just add some documentation?

You can create a PR for that. Here is the code for the linked page: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/installation/changing-config.xml#L62
