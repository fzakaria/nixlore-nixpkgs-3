From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 17:33:57 +0000
Message-ID: <8494.c115338264@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115338264
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems somewhat okay but it would be preferable to understand what kinds of data libs / bin depend on so that it can be minimized and all other auxiliary data goes to the "doc" like directory which is not allowed to be depended on by the libs / bin.

I suppose out could serve the purpose I'm talking about but it might make more sense to call it "aux" or something along those lines and get rid of the out identifier altogether when doing multiple outputs so that it is more descriptive.
