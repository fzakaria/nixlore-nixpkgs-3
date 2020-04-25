From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.brittany is broken
Date: Sat, 25 Apr 2020 10:16:04 +0000
Message-ID: <85923.c619355976@nixpkgs.nixlore.dev>
In-Reply-To: <85923@nixpkgs.nixlore.dev>
References: <85923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85923#issuecomment-619355976
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs butcher_1_3_3_1
(`brittany.override { butcher = butcher_1_3_3_1; }` builds fine)
