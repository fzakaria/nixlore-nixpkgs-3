From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.15.1 -> 1.16.0, cargo: 1.16.0 -> 1.17.0, bootstrap: 1.14.0 -> 1.15.1
Date: Tue, 04 Apr 2017 22:29:11 +0000
Message-ID: <24141.c291653856@nixpkgs.nixlore.dev>
In-Reply-To: <24141@nixpkgs.nixlore.dev>
References: <24141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24141#issuecomment-291653856
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixed the llvm issue, but the failing tests with `dlsym(__rustc_plugin_registrar): symbol not found` are still a problem. I've been working on some other stuff, but I should have some time to look into this now.
