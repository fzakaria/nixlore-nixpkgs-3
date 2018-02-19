From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: Bump default to 4.15.
Date: Mon, 19 Feb 2018 16:40:48 +0000
Message-ID: <35150.c366746092@nixpkgs.nixlore.dev>
In-Reply-To: <35150@nixpkgs.nixlore.dev>
References: <35150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35150#issuecomment-366746092
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I re-introduced the notion of different headers as part of musl work, so as to avoid causing problems (or reviewer burden to "prove" such did not exist) on other configurations/architectures/platforms....
This especially made sense as early on I was using either patched 4.14 headers or 4.15 RC's which were particularly poorly motivated as a new default :grin:.

Would it make sense to go back to having single version, now that this is merged?
