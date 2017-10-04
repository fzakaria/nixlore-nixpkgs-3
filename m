From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 2.12.0 -> 3.0.5
Date: Wed, 04 Oct 2017 08:39:11 +0000
Message-ID: <29859.c334087913@nixpkgs.nixlore.dev>
In-Reply-To: <29859@nixpkgs.nixlore.dev>
References: <29859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29859#issuecomment-334087913
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is good enough, cherry picked into release in https://github.com/NixOS/nixpkgs/commit/5dbe7ebfb0f82aac437017d03940c98d2707d84d

There is no list of broken packages. Packages are marked broken with a `broken` key in their meta, but this one was not.
