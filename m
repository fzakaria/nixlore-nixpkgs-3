From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Sat, 26 Jul 2014 20:04:35 +0000
Message-ID: <3382.c50246954@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-50246954
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because CURL_CA_BUNDLE is not set, but if you set this in curl
wrapper, it should be just fine.
On Jul 26, 2014 9:56 PM, "Kevin Burke" notifications@github.com wrote:

> For the failure case see for example
> https://gist.github.com/kevinburke/4d85873466903ba2e4c0
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-50246765.
