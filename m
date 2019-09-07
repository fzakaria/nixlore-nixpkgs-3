From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.4.2 -> 1.4.4
Date: Sat, 07 Sep 2019 15:31:44 +0000
Message-ID: <67648.c529118156@nixpkgs.nixlore.dev>
In-Reply-To: <67648@nixpkgs.nixlore.dev>
References: <67648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67648#issuecomment-529118156
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. It's a first for me too.

What happens is the user gets a breakage if allowUnfree is set to false. At that point I expect the user to look into the code. Is there anything we can do better?
