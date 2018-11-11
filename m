From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closh init at 0.2.2
Date: Sun, 11 Nov 2018 23:05:36 +0000
Message-ID: <44636.c437713962@nixpkgs.nixlore.dev>
In-Reply-To: <44636@nixpkgs.nixlore.dev>
References: <44636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44636#issuecomment-437713962
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, quick response :).

It's also possible this is a local error, or possibly from the issue with lumo; `lumo` imported `<nixpkgs>`, which in this case points to *another* branch of `nixpkgs`, (`release-18.09` on my system), while the `closh` and everything else was built on `master`.
