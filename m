From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various invalid MIME types
Date: Thu, 15 Nov 2018 14:23:52 +0000
Message-ID: <50402.c439056941@nixpkgs.nixlore.dev>
In-Reply-To: <50402@nixpkgs.nixlore.dev>
References: <50402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50402#issuecomment-439056941
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it seems that upstream has not released a version with the fixed commit in. The last tagged release was `0.23`, they haven't tagged anything with the fix commit in. We could build from their git head, I guess, although I'm reluctant to do so. Perhaps complain [upstream](https://gitlab.freedesktop.org/xdg/desktop-file-utils)?
