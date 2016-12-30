From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 30 Dec 2016 12:00:35 +0000
Message-ID: <21150.c269763966@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-269763966
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using my own machine with its extensive system package collection is too time-consuming for master build cycles over and over again, so I'll start using some AWS EC2 power on Monday.

@dezgeg @abbradar how are you guys' C programming skills? It might be worth looking into extending nscd. The objective would be to a) add the missing services and b) an additional passthru option for each of the services.
