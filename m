From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dnscrypt-proxy2: init
Date: Sun, 02 Feb 2020 00:07:18 +0000
Message-ID: <78543.c581083026@nixpkgs.nixlore.dev>
In-Reply-To: <78543@nixpkgs.nixlore.dev>
References: <78543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78543#issuecomment-581083026
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok @Atemu, I really want to get this merged for you.
I've:
* added a release note
* updated the test 
* removed dnscrypt-proxy v1

and while I updated the test I realized I couldn't use `settings` because the assertion on `configFile` would fail. I had to allow null unlike https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368728946.
