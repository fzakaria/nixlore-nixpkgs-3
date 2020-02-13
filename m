From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libobjc: 1.8.1 -> 1.9 -> 2.0
Date: Thu, 13 Feb 2020 09:47:53 +0000
Message-ID: <60296.c585640665@nixpkgs.nixlore.dev>
In-Reply-To: <60296@nixpkgs.nixlore.dev>
References: <60296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60296#issuecomment-585640665
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly not sure bumping was the right thing to do. As noted in #79175, it makes at least some software segfault. I'm not sure anyone else uses libobjc for anything else, so I actually revert the bump in there.
