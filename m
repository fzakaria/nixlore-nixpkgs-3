From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: install all outputs into the final store path
Date: Sun, 14 Apr 2019 18:55:25 +0000
Message-ID: <59487.c483040249@nixpkgs.nixlore.dev>
In-Reply-To: <59487@nixpkgs.nixlore.dev>
References: <59487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59487#issuecomment-483040249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm indeed, in the long term we should fix this for `buildEnv`. I guess that this patch is mergable as-is, I'll have a look at the build script of `buildEnv` in the next weeks and see how to implement this :)
