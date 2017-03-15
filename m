From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rq: build error when checking hashes
Date: Wed, 15 Mar 2017 04:34:59 +0000
Message-ID: <23899.c286638703@nixpkgs.nixlore.dev>
In-Reply-To: <23899@nixpkgs.nixlore.dev>
References: <23899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23899#issuecomment-286638703
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, I totally missed that. 

When the hashes are fixed, it fails later during v8-rs compilation. I also tried to bump version but wasn't able to get Cargo dependencies right.

Since the package is marked broken, it's not an issue anymore.
