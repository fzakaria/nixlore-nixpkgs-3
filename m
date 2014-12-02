From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-init: add expression and service
Date: Tue, 02 Dec 2014 09:39:48 +0000
Message-ID: <5196.c65204638@nixpkgs.nixlore.dev>
In-Reply-To: <5196@nixpkgs.nixlore.dev>
References: <5196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5196#issuecomment-65204638
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though these dynamic configuration daemons might look incompatible with NixOS, there is still a use for them in cloud environments, especially when doing dynamic scaling, and people can benefit from the features already implemented in cloud-init, without having to reimplement everything in nix.

I would like to merge this. @madjar could you perhaps add some paragraph in the description about the 'tension' between dynamic configuration and NixOS, so that it is clear, that using this might come 'at a cost'?
