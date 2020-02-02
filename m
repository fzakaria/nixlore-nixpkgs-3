From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS over TLS wiki setup not working
Date: Sun, 02 Feb 2020 22:47:19 +0000
Message-ID: <79102.c581186264@nixpkgs.nixlore.dev>
In-Reply-To: <79102@nixpkgs.nixlore.dev>
References: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102#issuecomment-581186264
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdot0x23 thank you for the reply! I don't know of any other place to raise the issue, hence here.
I have another way to validate: I am currently in a region where reddit.com is blocked. I am able to visit reddit.com on Firefox by enabling DoH. My main browser is chromium, but unfortunately DoH is not supported on GNU/Linux yet, and hence my attempt at wiring up DoT at the system level. My additional test that the DoT is not working is that I still can't access reddit.com on chromium and when using nslookup.
