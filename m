From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] softmaker-office: 972 -> 974
Date: Fri, 01 May 2020 09:14:49 +0000
Message-ID: <80793.c622313783@nixpkgs.nixlore.dev>
In-Reply-To: <80793@nixpkgs.nixlore.dev>
References: <80793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80793#issuecomment-622313783
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is starting to become a cat-and-mouse game. While it initially seemed that they were suggesting hosting tarballs elsewhere, they haven't replied to my proposal to either host it by archive.org or in a GitHub repo (through GitHub releases):

https://forum.softmaker.com/viewtopic.php?f=320&t=19327

I am starting to think it might be better to yank Softmaker Office/FreeOffice from master and move this to NUR instead. It simply breaks too often to have these packages in your system configuration.

@romildo any opinions?

I guess I can ask on the SoftMaker forums once more.
