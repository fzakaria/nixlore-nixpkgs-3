From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling systemd.network leads to "cannot compare an integer with a string"
Date: Wed, 29 Aug 2018 05:26:01 +0000
Message-ID: <45724.c416828506@nixpkgs.nixlore.dev>
In-Reply-To: <45724@nixpkgs.nixlore.dev>
References: <45724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45724#issuecomment-416828506
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add the rest of your `systemd.network` set. I think you need to specify additional entries, such as `systemd.network.netdevs`.
