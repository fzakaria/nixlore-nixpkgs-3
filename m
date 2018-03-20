From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Tue, 20 Mar 2018 00:28:47 +0000
Message-ID: <36248.c374431365@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#issuecomment-374431365
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying things out. I had hoped to have it ready for 18.03 but I need to throw some time at it this weekend.

> I pushed another change of the HOME variable thing in 20a7100

The escaping is wrong. Should be ```''$```. Anyway, I'll fix that.
