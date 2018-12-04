From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages does not properly install aeson
Date: Tue, 04 Dec 2018 23:07:51 +0000
Message-ID: <51227.c444294448@nixpkgs.nixlore.dev>
In-Reply-To: <51227@nixpkgs.nixlore.dev>
References: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227#issuecomment-444294448
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A colleague found a solution to this within our environment. Turned out to be in the way we're using Shake to bootstrap things from direnv. Thank you both for your help in isolating our error to our own environment. ❤️
