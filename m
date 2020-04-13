From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split lego state directories causes account rate limits
Date: Mon, 13 Apr 2020 21:12:05 +0000
Message-ID: <85152.c613100384@nixpkgs.nixlore.dev>
In-Reply-To: <85152@nixpkgs.nixlore.dev>
References: <85152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85152#issuecomment-613100384
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae I saw that issue and I don't intend to reintroduce it, but sharing _just_ the accounts folder would fix this issue without regression. Of course, I will test and ensure that is the case on my system first but rest assured I have no intention to completely undo #84781
