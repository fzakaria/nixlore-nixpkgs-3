From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli is broken on 19.09
Date: Mon, 14 Oct 2019 00:03:50 +0000
Message-ID: <71096.c541472524@nixpkgs.nixlore.dev>
In-Reply-To: <71096@nixpkgs.nixlore.dev>
References: <71096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71096#issuecomment-541472524
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a build issue with `azure-cli` not building on 19.09. Commenting it out, and other stuff allowed the upgrade to succeed.
