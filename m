From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbzip2 embeds g++ for compilation in Makefile
Date: Tue, 24 Nov 2015 09:09:26 +0000
Message-ID: <11212.c159202636@nixpkgs.nixlore.dev>
In-Reply-To: <11212@nixpkgs.nixlore.dev>
References: <11212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11212#issuecomment-159202636
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, our gcc does contain the `c++` symlink, so that name should work everywhere. I pushed that for simplicity.
