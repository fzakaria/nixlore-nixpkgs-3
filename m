From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pull module blacklist from Ubuntu and use it by default
Date: Tue, 28 Jan 2014 12:24:14 +0000
Message-ID: <1618.c33473672@nixpkgs.nixlore.dev>
In-Reply-To: <1618@nixpkgs.nixlore.dev>
References: <1618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1618#issuecomment-33473672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we could extract the files from their binary package instead. http://packages.ubuntu.com/saucy/kmod That should be even easier to update in future.
