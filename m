From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support: Add fetchfossil function.
Date: Sun, 21 Aug 2016 19:44:32 +0000
Message-ID: <17837.c241277431@nixpkgs.nixlore.dev>
In-Reply-To: <17837@nixpkgs.nixlore.dev>
References: <17837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17837#issuecomment-241277431
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, Fossil repositories are a single SQLite database. The `fossil open` command generates a working tree from the database, and there's just the single `.fslckout` file left in there.
