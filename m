From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP][DARWIN] libgsm: 1.0.13 -> 1.0.14 & improve cross platform support
Date: Thu, 09 Apr 2015 17:01:19 +0000
Message-ID: <7254.c91291679@nixpkgs.nixlore.dev>
In-Reply-To: <7254@nixpkgs.nixlore.dev>
References: <7254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7254#issuecomment-91291679
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I see libgsm.so having ~48kB on master. Is it even worth linking that dynamically? We don't save any rebuilds and it doesn't seem used in so many packages anyway.
