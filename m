From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: 1.4.904 -> 1.4.983
Date: Fri, 03 Jan 2020 23:26:23 +0000
Message-ID: <76902.c570728131@nixpkgs.nixlore.dev>
In-Reply-To: <76902@nixpkgs.nixlore.dev>
References: <76902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76902#issuecomment-570728131
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure https://github.com/NixOS/nixpkgs/pull/76705 broke ```qtkeychain``` or something else because running ```git revert -m 1 9ec439e009098b3132848c525a033a602f74faed``` fixes ```ld: cannot find -lsecret-1``` error.
