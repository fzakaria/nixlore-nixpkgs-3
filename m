From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 3.2.9 -> 4.0.1
Date: Mon, 18 Sep 2017 10:19:49 +0000
Message-ID: <29516.c330179710@nixpkgs.nixlore.dev>
In-Reply-To: <29516@nixpkgs.nixlore.dev>
References: <29516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29516#issuecomment-330179710
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4.x release doesn't break anything except that one change in the clustering protocol so I'm not sure that an attribute for redis3 is necessary.

I have already deployed some projects on Redis 4 without any hiccups or code changes.
