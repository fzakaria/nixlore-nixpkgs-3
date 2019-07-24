From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Wed, 24 Jul 2019 19:32:05 +0000
Message-ID: <62812.c514768822@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-514768822
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've made a few changes to get closer to the way bloop is packaged on other distributions.

This fix a few problems:
- ```bloop``` without argument now work properly
- ```bloop server``` work transparently without having to give it the --server-location
- it is possible to add java options the way bloop expects them ```bloop server -J-Xmx2G```

Thanks to @svalaskevicius for helping me improve this !
