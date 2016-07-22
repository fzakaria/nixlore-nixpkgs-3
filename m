From: "amosbird" <amosbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to change all nix packages' RUNPATH to RPATH?
Date: Fri, 22 Jul 2016 16:13:50 +0000
Message-ID: <16767.c234587277@nixpkgs.nixlore.dev>
In-Reply-To: <16767@nixpkgs.nixlore.dev>
References: <16767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16767#issuecomment-234587277
X-GitHub-Login: amosbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat  this dtags patch seems to have no effects on whether `RPATH` or `RUNPATH` being used. I've tried dropping the patch or setting `link_info.new_dtags = FALSE;`. All the nixpkgs still have RUNPATH being set instead of RPATH.
