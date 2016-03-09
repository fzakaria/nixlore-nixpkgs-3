From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github's response to the issues with the CocoaPods repository may be relevant to this repository
Date: Wed, 09 Mar 2016 22:47:07 +0000
Message-ID: <13774.c194550782@nixpkgs.nixlore.dev>
In-Reply-To: <13774@nixpkgs.nixlore.dev>
References: <13774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13774#issuecomment-194550782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe our typical workflows do _not_ include very frequent clones/fetches. (I discount active contributors, but there will likely never be more than thousands of those.)

It seems to me personally that CocoaPod wasn't using git in a fitting/efficient way. In any case, I believe NixOS.org is rather far from having similar problems and it shouldn't be hard to cope with them in case they appear in (far) future.
