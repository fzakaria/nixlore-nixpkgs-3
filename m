From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image: fix config
Date: Tue, 23 Aug 2016 13:33:18 +0000
Message-ID: <17940.c241731641@nixpkgs.nixlore.dev>
In-Reply-To: <17940@nixpkgs.nixlore.dev>
References: <17940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17940#issuecomment-241731641
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the right approach, but it seems like this is the active configuration. I think `demo.nix` should rather be included inline, so as to be easier to modify.
