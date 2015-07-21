From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 3.2.1 -> 3.4.2
Date: Tue, 21 Jul 2015 15:39:01 +0000
Message-ID: <8596.c123376023@nixpkgs.nixlore.dev>
In-Reply-To: <8596@nixpkgs.nixlore.dev>
References: <8596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8596#issuecomment-123376023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current default `qt5 = qt54;` doesn't even have such options. Instead, it's a set of separately built modules.

I didn't want to do larger changes on packages I don't use at all, as I can't even test them properly...
