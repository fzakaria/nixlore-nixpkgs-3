From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Tue, 10 Jul 2018 21:51:25 +0000
Message-ID: <43307.c403977685@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-403977685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems an issue only on the 18.03 branch.  Upgrading vlc to 3.0.3 would probably be easiest, but I wonder if that would be a too intrusive change (given the large numbering shift).
