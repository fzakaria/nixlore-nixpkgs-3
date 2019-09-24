From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfree not working for for unstable in users.users.user-name.packages
Date: Tue, 24 Sep 2019 15:27:06 +0000
Message-ID: <69347.c534611746@nixpkgs.nixlore.dev>
In-Reply-To: <69347@nixpkgs.nixlore.dev>
References: <69347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69347#issuecomment-534611746
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

import can work on any nix file. I don't really see why it should be expected to notice that the thing you have imported is a version of nixpkgs and pass the config in because of it
