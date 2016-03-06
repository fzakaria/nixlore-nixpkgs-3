From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Sun, 06 Mar 2016 10:23:41 +0000
Message-ID: <9604.c192866901@nixpkgs.nixlore.dev>
In-Reply-To: <9604@nixpkgs.nixlore.dev>
References: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604#issuecomment-192866901
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably better to either postpone or port atop that branch (which is possible immediately). I wouldn't be nice to have `$out` depend on pkgconfig...
