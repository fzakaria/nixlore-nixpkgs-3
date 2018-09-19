From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 04:22:27 +0000
Message-ID: <46139.c422646778@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#issuecomment-422646778
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have made it work as imports. However I had to do some funny things as makeWrapper doesn't have an option to set the interpreter of the executable it is wrapping. Furthermore the source file isn't even set to have the executable permission. While these things could be fixed upstream, I'm sure I'll deal with more of these sorts of things since I'm packaging a lot of scientific stuff and they are not always standards.
