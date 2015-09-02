From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 12:27:18 +0000
Message-ID: <9504.c137055736@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-137055736
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, so can we fix this in Nix? We could require all mulitple outputs to be present at build time. Not sure how hard is that to achieve in current code.
