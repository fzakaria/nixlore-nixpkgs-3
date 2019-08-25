From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Sun, 25 Aug 2019 23:27:34 +0000
Message-ID: <64669.c524673209@nixpkgs.nixlore.dev>
In-Reply-To: <64669@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#issuecomment-524673209
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `sortmerna` doesn't build on aarch64-linux. Maybe either somehow fix that (not sure whether it's supposed to) or mark it as disabled by having eg. `meta.platforms = "x86_64-linux"`?
