From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a trailing-slash-less path with nginx alias feature results in path traversal error
Date: Sun, 26 Apr 2020 09:22:09 +0000
Message-ID: <86025.c619516275@nixpkgs.nixlore.dev>
In-Reply-To: <86025@nixpkgs.nixlore.dev>
References: <86025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86025#issuecomment-619516275
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths without trailing slashes can be useful, they just shouldn't be used with `alias` — hence the warning. And I think you meant @7c6f434c, not `@raskin` :)
