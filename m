From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-openvpn uid conflicts with uid standard normal user
Date: Tue, 08 Dec 2015 13:12:04 +0000
Message-ID: <11317.c162875577@nixpkgs.nixlore.dev>
In-Reply-To: <11317@nixpkgs.nixlore.dev>
References: <11317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11317#issuecomment-162875577
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem.
@domenkozar My configuration is pretty small and you might be able to reproduce the problem. For me it happens when I try to sudo from my user account "thomad" it happens that nm-openvpn user is used for the sudo and so I can't sudo at all.

https://github.com/ThomasMader/configuration/blob/master/configuration.nix
