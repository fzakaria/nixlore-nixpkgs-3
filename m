From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs before 6.2.0 Improper Access Control via media-auth Attachment Authorization
Date: Wed, 23 Dec 2026 15:37:46 +0000
Message-ID: <606457.c7998593054@nixpkgs.nixlore.dev>
In-Reply-To: <606457@nixpkgs.nixlore.dev>
References: <606457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606457#issuecomment-7998593054
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU the query is the problem: https://github.com/suitenumerique/docs/commit/0664ab3e5683031457d9af6fcf10e81668c21a53#diff-cc27a5de6f1d8131250e4be30d0fd4c2f1a816bdc35951a9c86e6f13cd795019R2303

This was introduced in https://github.com/suitenumerique/docs/commit/2e04b63d2db3a8995aa611345d8c2baf8899f2f3, so 26.05 is also affected. Not going to bother trying a fix, marking as insecure.
