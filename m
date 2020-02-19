From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Wed, 19 Feb 2020 21:49:18 +0000
Message-ID: <24692.c588489081@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-588489081
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, @nh2: I think #80466 is the missing piece for gold as the default linker.
