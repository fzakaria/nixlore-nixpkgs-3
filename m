From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of depending on OSXPrivateSDK headers in runtime closures
Date: Wed, 21 Jun 2017 17:16:30 +0000
Message-ID: <26710.c310146173@nixpkgs.nixlore.dev>
In-Reply-To: <26710@nixpkgs.nixlore.dev>
References: <26710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26710#issuecomment-310146173
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal goal is to get rid of OSXPrivateSDK and cf-private altogether. Much of the work getting pure-darwin to work in the first place was to avoid that sort of thing, so I'm a little sad that it crept in.
