From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Sun, 12 Jan 2020 04:11:28 +0000
Message-ID: <74742.c573380339@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-573380339
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this isn't very helpful but then you need to figure out why they aren't seeing it.
Is the jack server running?
Can the applications connect to the jack server?
Are they compiled with jack support? (VCV worked out of the box for me so presumably you don't need to mess with that.)
