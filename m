From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.4.8 -> 2.5.2
Date: Mon, 14 Mar 2016 23:51:16 +0000
Message-ID: <13468.c196574248@nixpkgs.nixlore.dev>
In-Reply-To: <13468@nixpkgs.nixlore.dev>
References: <13468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13468#issuecomment-196574248
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the regression, the patch was somehow nilifying the shebang
