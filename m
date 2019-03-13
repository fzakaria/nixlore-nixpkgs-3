From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: fix configureFlags to not be one long string
Date: Wed, 13 Mar 2019 05:06:41 +0000
Message-ID: <57560.r213761744@nixpkgs.nixlore.dev>
In-Reply-To: <57560@nixpkgs.nixlore.dev>
References: <57560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57560#pullrequestreview-213761744
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran a test in a vm and it looked good.


Verified that `configureFlags` looked [appropriate](https://gist.github.com/worldofpeace/14802fac2db3ab2846017ff3f2641e4a)

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
