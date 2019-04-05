From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nauty: disable cpu feature detection
Date: Fri, 05 Apr 2019 13:11:56 +0000
Message-ID: <58961.c480269906@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961#issuecomment-480269906
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into that. I'm still a bit confused as to weather or not gcc has software fallbacks at runtime when those instructions are missing, but at least for popcnt it apparently hasn't.
