From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Mon, 08 Oct 2018 20:49:15 +0000
Message-ID: <47859.c427974398@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-427974398
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did dig a bit deeper into it. Nextclouds updater logic polls some updater server, it's configuration can be found here:
https://github.com/nextcloud/updater_server/blob/master/config/config.php#L106

So basically nextcloud 14.0.1 is also delivered on both "production" and "stable" channels.
