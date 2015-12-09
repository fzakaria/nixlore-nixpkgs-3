From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 09 Dec 2015 14:21:24 +0000
Message-ID: <7701.c163253307@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-163253307
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think we have to build pcrecpp: http://hydra.nixos.org/build/28419052/nixlog/1/raw . It breaks mongodb, not a nice thing. Splitting into further outputs `devcpp` and `libcpp` should be enough right?
