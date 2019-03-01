From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network manager on KDE: can't configure network
Date: Fri, 01 Mar 2019 16:58:36 +0000
Message-ID: <56410.c468734432@nixpkgs.nixlore.dev>
In-Reply-To: <56410@nixpkgs.nixlore.dev>
References: <56410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56410#issuecomment-468734432
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't know what happened. I copied .local and .config to a backup .local_old and .config_old. Then I moved the folders from the old user: it worked. Then I removed .local/.config, and replaced back .local_old and .config_old to their original names... And it was working, even with the old conf ! Mystery... but my problem is solved. Guess we can close the issue?
