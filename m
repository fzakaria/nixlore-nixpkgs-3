From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dillinger: init at 2017-10-08 with module and minimal test
Date: Sun, 22 Apr 2018 12:14:27 +0000
Message-ID: <32275.c383377216@nixpkgs.nixlore.dev>
In-Reply-To: <32275@nixpkgs.nixlore.dev>
References: <32275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32275#issuecomment-383377216
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I just rebased this on the current master but dillinger is based on [`nodejs-4_x`](https://github.com/joemccann/dillinger/blob/9581db83096a29948c7059bb421fd27e23f4f7f8/package.json#L41) which has already been deprecated. I built this with nodejs-6_x and it still seems to run fine.
I'm not sure if I should either use node 6 or close the PR for now and hope that some day dillinger will use nodejs 6 by default.
