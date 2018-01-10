From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sambaMaster: init at 4.8_2017-12-25
Date: Wed, 10 Jan 2018 00:02:20 +0000
Message-ID: <33256.c356454474@nixpkgs.nixlore.dev>
In-Reply-To: <33256@nixpkgs.nixlore.dev>
References: <33256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33256#issuecomment-356454474
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas 
[Samba tests work](https://gist.github.com/lukeadams/1889668b271bf8a9c1fde0aedfcea26a)!  The tests check `samba` not `sambaMaster` by default (although the patch and service commits affect both). 
Also ran tests with sambaMaster and they passed as well.

I'm currently running this on my NAS without issue.
