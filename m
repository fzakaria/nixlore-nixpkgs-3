From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 16:29:57 +0000
Message-ID: <35032.c366285519@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366285519
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti thanks for 25ee251. I didn't realize we were bypassing the Haskell interface to override `outputs`.
