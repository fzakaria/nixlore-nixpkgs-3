From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix CVE-2015-7747
Date: Thu, 05 Nov 2015 11:53:10 +0000
Message-ID: <10829.c154039893@nixpkgs.nixlore.dev>
In-Reply-To: <10829@nixpkgs.nixlore.dev>
References: <10829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10829#issuecomment-154039893
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's basically only used in mpd and SDL*, which doesn't sound critical to me and can go through staging (SDL\* have nontrivial reverse dep tree).
