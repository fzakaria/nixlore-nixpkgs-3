From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update default attributes to latest version available
Date: Wed, 30 Mar 2022 04:20:00 +0000
Message-ID: <40015.c1082605190@nixpkgs.nixlore.dev>
In-Reply-To: <40015@nixpkgs.nixlore.dev>
References: <40015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40015#issuecomment-1082605190
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. I've run into problems with readline6 on aarch64-darwin that are resolved by using readline81: `tig` crashes on search, and the line editor and pager in `psql` from postgres_13 behave poorly.
