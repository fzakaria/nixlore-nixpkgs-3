From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Mon, 29 May 2017 21:12:58 +0000
Message-ID: <25931.c304731841@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304731841
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Consistency* is a strong reason to move either MySQL to `/var/db` or Postgres to `/var/lib`. The first option requires *one* breaking change, the second option requires *two*. Therefore, this PR should have not been merged the way it was.
