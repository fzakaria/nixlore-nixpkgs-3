From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resume from hibernate fails in LVM on LUKS setup
Date: Tue, 19 Jul 2016 10:02:18 +0000
Message-ID: <8803.c233586795@nixpkgs.nixlore.dev>
In-Reply-To: <8803@nixpkgs.nixlore.dev>
References: <8803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8803#issuecomment-233586795
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a patch which potentially fixes this (#17100) but I need testing from someone with this bug, both with and without `resumeDevice` (but without any manual delays, of course).
