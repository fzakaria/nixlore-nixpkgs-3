From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: criu package requires CONFIG_CHECKPOINT_RESTORE kernel option to work
Date: Sat, 21 May 2016 20:32:02 +0000
Message-ID: <3982.c220798857@nixpkgs.nixlore.dev>
In-Reply-To: <3982@nixpkgs.nixlore.dev>
References: <3982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3982#issuecomment-220798857
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't mark it as broken, as not everyone is running it on nixos, and even on nixos you can enable CONFIG_EXPERT and CONFIG_CHECKPOINT_RESTORE. We should reevalute what CONFIG_EXPERT does in newer kernels, it might not be so wrong to enable it.
