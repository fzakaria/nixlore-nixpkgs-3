From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix ZFS root mount
Date: Tue, 22 Sep 2015 17:23:31 +0000
Message-ID: <9905.c142355088@nixpkgs.nixlore.dev>
In-Reply-To: <9905@nixpkgs.nixlore.dev>
References: <9905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9905#issuecomment-142355088
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington that fixes it with `mountpoint=legacy`, but will still break boot without `mountpoint=legacy` afaict, which worked before.
