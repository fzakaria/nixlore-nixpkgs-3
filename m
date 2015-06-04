From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Thu, 04 Jun 2015 14:29:36 +0000
Message-ID: <7859.c108915178@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-108915178
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the very same issue. i have ext4 on a SSD and two HDDs, no LVM involved. I'm back on 2d8cfe7 plus my local patches for some package updates because of this. 

I guess the issue is solved but the channel is not updated for this yet, is it?
