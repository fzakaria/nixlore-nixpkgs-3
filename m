From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 16:21:45 +0000
Message-ID: <40430.c388638540@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388638540
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It (neither `liblapack` nor `atlas`) doesn't end up in the result closure either, so I think its safe to remove.
