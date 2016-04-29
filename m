From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-6_x : init at 6.0.0
Date: Fri, 29 Apr 2016 07:06:22 +0000
Message-ID: <15062.c215643349@nixpkgs.nixlore.dev>
In-Reply-To: <15062@nixpkgs.nixlore.dev>
References: <15062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15062#issuecomment-215643349
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I actually talked to @svanderburg about this and his comment was that he would prefer to have separate functions for each version because if at some point _only_ v4 needs some patch you have to refactor the abstraction. In the current setup that should be easy/easier I guess.
