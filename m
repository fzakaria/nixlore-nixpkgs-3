From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Thu, 22 Jun 2017 20:39:29 +0000
Message-ID: <26772.c310496072@nixpkgs.nixlore.dev>
In-Reply-To: <26772@nixpkgs.nixlore.dev>
References: <26772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772#issuecomment-310496072
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 nope, seems that patch doesn't apply... (There's `build/gyp/pylib/gyp/xcode_emulation.py` instead, but the patch seems not even close to applicable.)

What is that no-xcode problem?
