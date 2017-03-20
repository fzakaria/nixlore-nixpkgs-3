From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libs: make splitString also split last separator
Date: Mon, 20 Mar 2017 15:40:05 +0000
Message-ID: <23851.c287799160@nixpkgs.nixlore.dev>
In-Reply-To: <23851@nixpkgs.nixlore.dev>
References: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851#issuecomment-287799160
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the (original) author had performance in mind.  Nix lists are monolithic arrays, unlike what functional languages typically provide.
