From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ec2 tools cannot be installed
Date: Tue, 19 Jan 2016 11:35:04 +0000
Message-ID: <12466.c172824531@nixpkgs.nixlore.dev>
In-Reply-To: <12466@nixpkgs.nixlore.dev>
References: <12466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12466#issuecomment-172824531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better try explicitly `nix-env -iA nixpkgs.ec2_api_tools`. Note that the wiki contents sometimes tend to be of not very high quality.
