From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwm: 2.2.2 -> 1406
Date: Tue, 08 Mar 2016 15:19:16 +0000
Message-ID: <13739.c193821325@nixpkgs.nixlore.dev>
In-Reply-To: <13739@nixpkgs.nixlore.dev>
References: <13739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13739#issuecomment-193821325
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo did you have luck testing it? You might want to have a look at the `NIX_PATH` environment variable to set your `nixpkgs` and `nixos-config` permanently. I guess building the new configuration will take while due the switch to master branch. In the meantime I have built and tested your changes locally and everything works fine. I would be happy to merge this if no one else has something to add.
