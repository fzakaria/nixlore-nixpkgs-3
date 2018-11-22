From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl depends on build-time perl
Date: Thu, 22 Nov 2018 20:02:13 +0000
Message-ID: <50921.c441112530@nixpkgs.nixlore.dev>
In-Reply-To: <50921@nixpkgs.nixlore.dev>
References: <50921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50921#issuecomment-441112530
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I didn't notice it was dev and not bin.  It turns out I still had `propagatedNativeBuildInputs` going.  Changing that back to `nativeBuildInputs` fixed it.

So, everything is good now!  Are you going to do a PR for this?
