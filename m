From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sun, 25 Aug 2019 19:59:18 +0000
Message-ID: <67392.c524659145@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524659145
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`binPath` sounds like it would be `bin/`...  That could be confusing for someone seeing it for the first time. Maybe`mainBin` so it does what it says?
