From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 16:47:59 +0000
Message-ID: <39476.c384711107@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384711107
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong :-1:  on this we don't want to let users build chromium if it times out on hydra.

cc @fpletz @vcunat @domenkozar 

I'd prefer reverting this.
