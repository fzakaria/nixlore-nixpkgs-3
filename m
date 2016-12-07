From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 12
Date: Wed, 07 Dec 2016 17:31:00 +0000
Message-ID: <20972.c265514128@nixpkgs.nixlore.dev>
In-Reply-To: <20972@nixpkgs.nixlore.dev>
References: <20972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20972#issuecomment-265514128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libdwarf`: fixed up in master and 16.09, except that `darwin.dtrace` probably contains an embedded copy in it's code which I don't feel like digging in.
