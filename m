From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud module: document process for using with pgsql unix auth
Date: Sat, 10 Nov 2018 14:23:13 +0000
Message-ID: <50115.c437587306@nixpkgs.nixlore.dev>
In-Reply-To: <50115@nixpkgs.nixlore.dev>
References: <50115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50115#issuecomment-437587306
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually `/tmp/.s.PGSQL.5432`, and the `.s.PGSQL.5432` is automatically added by Nextcloud. Actually, I wanted to try to investigate whether that's not a security issue, as distributions usually place it in `/run/postgresql/.s.PGSQL.5432`, but didn't find the time to do it yet.
