From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Wed, 02 Sep 2015 15:41:14 +0000
Message-ID: <9607.c137137736@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137137736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We call them lists, but unlike what's typical in functional languages, they actually _are_ implemented as contiguous arrays IIRC.
