From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Wed, 04 Sep 2019 15:06:44 +0000
Message-ID: <62743.c527943965@nixpkgs.nixlore.dev>
In-Reply-To: <62743@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#issuecomment-527943965
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh I haven't tried it yet, but I'd try to build weechat (and some of the scripts we support here) with python3 and if that works I'd simply pin `python` to `python3` for weechat.
