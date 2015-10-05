From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added libcxxabi workaround
Date: Mon, 05 Oct 2015 21:02:29 +0000
Message-ID: <10093.c145667640@nixpkgs.nixlore.dev>
In-Reply-To: <10093@nixpkgs.nixlore.dev>
References: <10093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10093#issuecomment-145667640
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as far as I remember `libstdc++` is needed for FOSS drivers only -- optional support would indeed be better if it can give breakage However I think it would be nicer to move this work on top of #8299 -- it can potentially fix lots of other things (and without `LD_PRELOAD`s!). Would you mind?
