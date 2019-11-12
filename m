From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Tue, 12 Nov 2019 13:13:51 +0000
Message-ID: <73261.c552887781@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#issuecomment-552887781
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm nervous about dropping Qt 5.9.  It's the last release which supports
QtWebkit, which I think is still somewhat widely used.  It's also still
supported by upstream for another six months.  I'm not sure we should
drop it before then.
