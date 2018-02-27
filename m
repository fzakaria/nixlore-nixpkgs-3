From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7 fails to build recently
Date: Tue, 27 Feb 2018 09:36:44 +0000
Message-ID: <35692.c368808571@nixpkgs.nixlore.dev>
In-Reply-To: <35692@nixpkgs.nixlore.dev>
References: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692#issuecomment-368808571
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried building with gcc overridden to gcc6 &ndash; via the usual `stdenv = overrideCC stdenv gcc6;` as in many other places, but that wasn't enough for me.
