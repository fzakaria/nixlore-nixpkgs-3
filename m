From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Wed, 08 Mar 2017 13:28:42 +0000
Message-ID: <14874.c285040093@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-285040093
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya You probably *should* have bothered to look at what `checkAws` does, because it throws an exception.

And no, I'm not going to drop S3/Cloudfront because of an occasional 404.
