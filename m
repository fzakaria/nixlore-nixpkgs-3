From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Fri, 18 Jun 2021 14:40:47 +0000
Message-ID: <84446.c864088000@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-864088000
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 About the virtualHost attribute for nginx, I'm not sure this is a common pattern. Usually high level modules make use of low level modules and if you want to do some more configuration on the low level module you can do it directly using it's interface.

For the PR I will have a look and comment there
