From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud module: document process for using with pgsql unix auth
Date: Sat, 10 Nov 2018 14:24:35 +0000
Message-ID: <50115.c437587418@nixpkgs.nixlore.dev>
In-Reply-To: <50115@nixpkgs.nixlore.dev>
References: <50115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50115#issuecomment-437587418
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(BTW, if setting it to `/tmp/.s.PGSQL.5432`, as I did initially, then it tried to open `/tmp/.s.PGSQL.5432/.s.PGSQL.5432` and failed with it)

Do you think I could word this more clearly? I was thinking the minimal explanation of how to do it with postgresql would avoid cluttering the option documentation, but maybe it deserves a sentence to explain *why* `/tmp`?
