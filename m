From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image generation tests
Date: Tue, 18 Apr 2017 03:15:38 +0000
Message-ID: <24973.c294662496@nixpkgs.nixlore.dev>
In-Reply-To: <24973@nixpkgs.nixlore.dev>
References: <24973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24973#issuecomment-294662496
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an example of why this makes me sad, I want to adjust the GCE and Azure image generation processes to use `make-disk-image.nix` but I don't have an easy way to test either image without signing up for an account in both those systems. With AWS, I just ran the EC2 tests and got a decent amount of confidence in the outcome.
