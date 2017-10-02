From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch-bower: init at 2017-09-27
Date: Mon, 02 Oct 2017 13:36:51 +0000
Message-ID: <29856.c333536340@nixpkgs.nixlore.dev>
In-Reply-To: <29856@nixpkgs.nixlore.dev>
References: <29856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29856#issuecomment-333536340
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Ah right, forgot about that. I'd rather see it as `bower`, since the other `notmuch` MUAs `alot`and `astroid` also have just their names as package names. 

But I'm not familiar with the popularity of JS bower. If you feel like people will confuse it easily, I'd say it's `notmuch-bower` (since the use case is bound tight to the `notmuch` system).

Would you mind taking the choice? I can do the change, based on your decision.
