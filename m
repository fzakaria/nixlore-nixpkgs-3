From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Backport steam chrootenv improvements
Date: Wed, 11 Nov 2015 12:31:26 +0000
Message-ID: <10966.c155764918@nixpkgs.nixlore.dev>
In-Reply-To: <10966@nixpkgs.nixlore.dev>
References: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966#issuecomment-155764918
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm biased of course (since I created the issue), but I think the "lib -> lib32 symlink on 64-bit arch" thing is a bug that needs to be fixed (backported).
