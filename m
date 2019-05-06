From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 4.3.2 -> 5.0.1
Date: Mon, 06 May 2019 14:04:41 +0000
Message-ID: <60744.c489632618@nixpkgs.nixlore.dev>
In-Reply-To: <60744@nixpkgs.nixlore.dev>
References: <60744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60744#issuecomment-489632618
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I see this, the original Nixpkgs repo already builds swift with default clang instead of hardcoding `clang_5`. So there must be something else going on.

The other two changes check out fine on my end. If you want, I can easily add them to this pull request.
