From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup PostgreSQL for state version 17.09
Date: Mon, 29 May 2017 20:52:50 +0000
Message-ID: <25753.c304728974@nixpkgs.nixlore.dev>
In-Reply-To: <25753@nixpkgs.nixlore.dev>
References: <25753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25753#issuecomment-304728974
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking if changing the data dir to `/var/db` makes sense. I would rather keep it in `/var/lib` as this is more common. See also discussion in #25931.
