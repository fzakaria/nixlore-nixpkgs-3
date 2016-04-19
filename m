From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Tue, 19 Apr 2016 13:53:13 +0000
Message-ID: <14817.c211931200@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-211931200
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I've also wondered how `pkg.dev` and `foo.crossDrv` interact.. E.g. do `foo.dev.crossDrv` and `foo.crossDrv.dev` both work and give the same result.
