From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeoffice: 971 -> 973
Date: Tue, 19 Nov 2019 21:20:10 +0000
Message-ID: <73704.c555720219@nixpkgs.nixlore.dev>
In-Reply-To: <73704@nixpkgs.nixlore.dev>
References: <73704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73704#issuecomment-555720219
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since there are still a lot of other icon sizes (32, 48, 64, 72, 128, 256, 512, 512), I guess one solution would be to not include the 96x96 application icons, what do you think?

Seems reasonable. I have pushed a commit that removes the resulting broken symbolic links.
