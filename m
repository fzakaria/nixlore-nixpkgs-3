From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-tensorboard: 1.14.0 -> 2.0.0
Date: Sun, 17 Nov 2019 14:44:03 +0000
Message-ID: <71890.c554752239@nixpkgs.nixlore.dev>
In-Reply-To: <71890@nixpkgs.nixlore.dev>
References: <71890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71890#issuecomment-554752239
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we don't want to bump the package to 2.x and rather put 2.x in a separate package.

See https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-540603495

(tensorflow-tensorboard was updated to 1.15.0 meanwhile in 152d2fd22c5346fa2614825c9e03051e21bd1d72)
