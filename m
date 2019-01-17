From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Thu, 17 Jan 2019 14:39:23 +0000
Message-ID: <47474.c455194295@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-455194295
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chasevasic @xaverdh can you look into https://github.com/NixOS/nixpkgs/pull/52991? I've removed hard binding to swap devices for zram and I can't reproduce this issue.
