From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos containers: fix system path when reloading
Date: Fri, 11 Sep 2015 14:24:02 +0000
Message-ID: <9772.c139559937@nixpkgs.nixlore.dev>
In-Reply-To: <9772@nixpkgs.nixlore.dev>
References: <9772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9772#issuecomment-139559937
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would break imperative containers, since `SYSTEM_PATH` isn't set.
