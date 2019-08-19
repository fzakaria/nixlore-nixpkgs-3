From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable cgroup accounting
Date: Mon, 19 Aug 2019 15:17:23 +0000
Message-ID: <29095.c522623775@nixpkgs.nixlore.dev>
In-Reply-To: <29095@nixpkgs.nixlore.dev>
References: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-522623775
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>this might already be enabled per default half-way

thanks for noticing! can you create an issue or PR to change `systemd.enableCgroupAccounting`?

>Are there any recent figures about performance implications when enabling the rest?

i don't know any. i have no issues on my servers where i set it manually
