From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Sun, 02 Dec 2018 21:11:15 +0000
Message-ID: <51044.c443542399@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-443542399
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M-Gregoire thanks a lot for your detailed feedback! I'll look into it tomorrow.
@worldofpeace as you :+1:-ed @M-Gregoire's comment, did you have similar results?

@alexeymuranov I doubt that they actively support downgrades. Before I filed #50463 I tested this on my local Nextcloud setup and it managed to migrate my configurations and it found an existing sync in `~/Nextcloud`.
Regarding the issue with symlinks: the issue you've linked (nextcloud/desktop#250) states that symlinks in folder syncs aren't support officially right? But thanks a lot for the research, I'm a bit tired ATM, so I'll have a look at all the issues tomorrow :)
