From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt56.qtwebengine, qt57.qtwebengine: make them build
Date: Thu, 03 Nov 2016 15:34:54 +0000
Message-ID: <20010.c258178551@nixpkgs.nixlore.dev>
In-Reply-To: <20010@nixpkgs.nixlore.dev>
References: <20010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20010#issuecomment-258178551
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zraexy Can we just use the `update.py` script from `qtwebengine-5.7.0`, but roll back the `CLANG_REVISION`?
