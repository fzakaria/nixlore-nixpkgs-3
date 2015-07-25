From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc can fail to find header files (and libraries?) when building packages
Date: Sat, 25 Jul 2015 13:00:52 +0000
Message-ID: <8676.c124844965@nixpkgs.nixlore.dev>
In-Reply-To: <8676@nixpkgs.nixlore.dev>
References: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676#issuecomment-124844965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no reason not to fix this. I expect it to be relatively easy, with using some `realpath` or such...
