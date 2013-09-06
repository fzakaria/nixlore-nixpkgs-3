From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding FriBID browser plugin
Date: Fri, 06 Sep 2013 04:34:02 +0000
Message-ID: <918.c23918316@nixpkgs.nixlore.dev>
In-Reply-To: <918@nixpkgs.nixlore.dev>
References: <918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/918#issuecomment-23918316
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I don't expect any of the nixpkgs:ers to have a BankID, the easiest way
to verify that it is working is to install and restart your browser and point
it to the Swedish tax agency common login:

https://ssop1.skatteverket.se/za/za_ssofront/d/login/action

And if you get a little window it means it's working. Just press cancel.
