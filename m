From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-closure: needs build system mkdir and jq
Date: Tue, 13 Nov 2018 21:40:55 +0000
Message-ID: <42794.c438448351@nixpkgs.nixlore.dev>
In-Reply-To: <42794@nixpkgs.nixlore.dev>
References: <42794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42794#issuecomment-438448351
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can figure out how to get rid of the "builder" here. Right now, it doesn't run the hooks to add nativeBuildInputs to PATH.
