From: "koolfy" <koolfy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Mon, 25 Nov 2019 22:35:13 +0000
Message-ID: <62743.c558371596@nixpkgs.nixlore.dev>
In-Reply-To: <62743@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#issuecomment-558371596
X-GitHub-Login: koolfy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I just wanted to drop by very quickly to publicly state that I am aware of the pycryptodome issue, and very ashamed of it. Work on that front has started out a while ago (proof: https://github.com/python-otr/pure-python-otr/issues/68 ) and I'm the one responsible for the lack of progress :(

Thanks for the hack to make it work, I promise I'm trying to sort it out soon so you don't need to ship pycrypto just for potr anymore :/
