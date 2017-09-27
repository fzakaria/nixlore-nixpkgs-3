From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG without GTK2
Date: Wed, 27 Sep 2017 22:44:00 +0000
Message-ID: <29875.c332676658@nixpkgs.nixlore.dev>
In-Reply-To: <29875@nixpkgs.nixlore.dev>
References: <29875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29875#issuecomment-332676658
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thank you!

I tried `environment.noXlibs = true` but it still tries to pull GTK without my patch though. :/
