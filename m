From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeWrapper --add-flags only prepends flags
Date: Mon, 19 Oct 2020 14:23:56 +0000
Message-ID: <85510.c712195432@nixpkgs.nixlore.dev>
In-Reply-To: <85510@nixpkgs.nixlore.dev>
References: <85510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85510#issuecomment-712195432
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least Rofi is one usecase. I read about this somewhere and it turned out that there isn't any standard on how the program should behave (e.g., whether to take into account the first or last occurrence), so either way is an ok behavior for an application. That's why it'd be nice if `--add-flags` would work with both ways.
