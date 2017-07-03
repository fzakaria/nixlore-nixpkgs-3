From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Mon, 03 Jul 2017 08:50:33 +0000
Message-ID: <27024.c312587543@nixpkgs.nixlore.dev>
In-Reply-To: <27024@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#issuecomment-312587543
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issues raised in this PR are valid for many other ruby applications packaged with bundlerEnv and that provide `bundler` by accident, such as Jekyll.
Maybe we could generalize the packaging of applications delivered as gems
