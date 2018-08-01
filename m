From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Wed, 01 Aug 2018 18:18:36 +0000
Message-ID: <44284.c409672025@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409672025
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the shutdown issue, you can try `acpi_rev_override=5` as a kernel parameter (if I remember correctly, I got it from a Arch thread and then another source which said 5 fixed some power management problems), never had any major problems on my 9570 for nixOS. Suspend and resume also works fine on mine.
