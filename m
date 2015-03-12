From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub sha256 checksum error
Date: Thu, 12 Mar 2015 17:08:53 +0000
Message-ID: <6750.c78530877@nixpkgs.nixlore.dev>
In-Reply-To: <6750@nixpkgs.nixlore.dev>
References: <6750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6750#issuecomment-78530877
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's just using the standard nix recursive directory hasher. Not sure how to invoke that manually, but maybe someone else is.
