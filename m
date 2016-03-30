From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman on OS X doesn't build with FSEvents
Date: Wed, 30 Mar 2016 08:45:23 +0000
Message-ID: <14309.c203325153@nixpkgs.nixlore.dev>
In-Reply-To: <14309@nixpkgs.nixlore.dev>
References: <14309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14309#issuecomment-203325153
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude perhaps? Looks like it's either not getting CoreFoundation or CoreFoundation is missing `CFFileDescriptorContext`?
