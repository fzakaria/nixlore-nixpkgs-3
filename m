From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchpatch: quote excludes
Date: Sun, 15 Jul 2018 12:15:51 +0000
Message-ID: <43538.c405088058@nixpkgs.nixlore.dev>
In-Reply-To: <43538@nixpkgs.nixlore.dev>
References: <43538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43538#issuecomment-405088058
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added another commit that checks for empty files. It is a bit verbose because I check at every step, but I think the improved error messages are worth it.
