From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Fri, 03 Apr 2020 01:01:42 +0000
Message-ID: <83770.c608172342@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-608172342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai it seems like @danbst was suggesting that `/tmp` is fine for users running a copy of `postgresql`, and he gave an example of how to do so. @aszlig was suggesting that it is best to use `/run/postgresql` for a system copy of `postgresql`.
