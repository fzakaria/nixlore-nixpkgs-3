From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lm-sensors sensord is not currently available
Date: Sun, 12 Feb 2017 18:47:16 +0000
Message-ID: <17040.c279238902@nixpkgs.nixlore.dev>
In-Reply-To: <17040@nixpkgs.nixlore.dev>
References: <17040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17040#issuecomment-279238902
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `rrdtool` a large dependency ? If it is, a nice solution could be to add a `sensord` option to the package definition, that would control whether to compile `sensord` or not. You could then also even add a `lm-sensors-with-sensord` package to `all-packages.nix`.
Are you still (or is anyone else) interested in this feature and would be willing to do it ? If not, this issue can be closed.
