From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: fix, update, add console version
Date: Sat, 08 Nov 2014 21:01:59 +0000
Message-ID: <4822.c62278687@nixpkgs.nixlore.dev>
In-Reply-To: <4822@nixpkgs.nixlore.dev>
References: <4822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4822#issuecomment-62278687
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did build, because `meta` is not evaluated during build. Empty license shouldn't prevent building on Hydra. I'll put the suggested license. I assume the others are different choices for the user, or is it that different files are under different licenses?
