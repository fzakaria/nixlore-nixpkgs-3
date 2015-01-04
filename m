From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Sun, 04 Jan 2015 22:13:03 +0000
Message-ID: <4491.c68651808@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-68651808
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could then include both, making the sha256 attribute mandatory? The sha1/md5 can be used to check against upstream lists, whereas the sha256 serves to give you certainty that what you're deploying is what you think it is.
