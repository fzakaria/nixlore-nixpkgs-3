From: "riannucci" <riannucci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 23 Jan 2020 01:24:30 +0000
Message-ID: <78341.c577463198@nixpkgs.nixlore.dev>
In-Reply-To: <78341@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#issuecomment-577463198
X-GitHub-Login: riannucci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, now I'm not sure if this will work correctly because I don't think the envvar will be set outside of setup.py; I'll restore the hack to hard-code the lookup path directly into _enchant.py
