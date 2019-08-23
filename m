From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.2 -> 2.5.3
Date: Fri, 23 Aug 2019 09:22:27 +0000
Message-ID: <67306.c524242590@nixpkgs.nixlore.dev>
In-Reply-To: <67306@nixpkgs.nixlore.dev>
References: <67306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67306#issuecomment-524242590
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I didn't find a proper way to override the value with a cmake flag. I thought that the simplest approach would be to explicitly set a different install destination in the cmake flag as you'd have to override the pkgconfig vars from `qtbase`.

Is that fine for you or would you suggest something else? : )
