From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module gitlab-runner: introduce configOptions and configFile
Date: Tue, 22 Aug 2017 21:17:02 +0000
Message-ID: <28293.c324154248@nixpkgs.nixlore.dev>
In-Reply-To: <28293@nixpkgs.nixlore.dev>
References: <28293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28293#issuecomment-324154248
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp as @globin said, nix configuration is merge-able.

If someone has some time to spare, extra options can be added to this module easily without breaking compatibilty - this is not possible when you stitch together text.

The same change (replacing the text config with a toml-generator) was introduced to influxdb with 9c1943fb6fc9cd82cf121d06a6d16e945929ea56 .
