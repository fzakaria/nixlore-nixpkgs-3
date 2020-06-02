From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-transcoding: init at 0.25.2
Date: Tue, 02 Jun 2020 15:56:26 +0000
Message-ID: <69102.c637644019@nixpkgs.nixlore.dev>
In-Reply-To: <69102@nixpkgs.nixlore.dev>
References: <69102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69102#issuecomment-637644019
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like handbrake isn’t building on Darwin because it depends on numactl, which is not supported on Darwin. If you have a macOS system you could look into whether this is easy to get around. If not I can take a look.
