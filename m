From: "namore" <namore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gorilla-bin: init at 1.5.3.7
Date: Thu, 29 Dec 2016 01:18:24 +0000
Message-ID: <21449.c269567286@nixpkgs.nixlore.dev>
In-Reply-To: <21449@nixpkgs.nixlore.dev>
References: <21449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21449#issuecomment-269567286
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I interpret the CI build logs correctly, gtk requires a rebuild from source currently, which causes log files that exceed the 4mb limit. The other tests passed, so I suppose everything is working.
