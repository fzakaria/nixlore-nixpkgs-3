From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: fix icon not found
Date: Sat, 21 Jul 2018 15:42:07 +0000
Message-ID: <43807.c406804881@nixpkgs.nixlore.dev>
In-Reply-To: <43807@nixpkgs.nixlore.dev>
References: <43807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43807#issuecomment-406804881
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the 18.03 branch and it has an older version of postman (5.5.2 vs 5.5.3) that doesn't have this issue. It actually handles the icon better than the current version (extracts it from the package instead of downloading it).
