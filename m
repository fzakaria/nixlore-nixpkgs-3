From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Wed, 20 Mar 2019 18:52:02 +0000
Message-ID: <57697.c474981424@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-474981424
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unexpected, but I guess it might depend on one of the tools omitted in the stdenv without cc.
