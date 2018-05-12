From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materia-theme: unset $name in install script
Date: Sat, 12 May 2018 22:04:59 +0000
Message-ID: <40409.c388586537@nixpkgs.nixlore.dev>
In-Reply-To: <40409@nixpkgs.nixlore.dev>
References: <40409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40409#issuecomment-388586537
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is this also broken on stable?

The `name` environment variable seems to be introduced in `install.sh` in commit https://github.com/nana-4/materia-theme/commit/960249da9859908a09f84fa0e499857a7dc6f74c#diff-3fbb47e318cd8802bd325e7da9aaabe8 from Jan 11.

So it may be broken on stable too.
