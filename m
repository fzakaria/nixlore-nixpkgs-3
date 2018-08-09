From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Thu, 09 Aug 2018 19:15:34 +0000
Message-ID: <44740.c411866461@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411866461
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ignore the tests, `tests/mysql` uses `pkgs.mysql` , which is an alias for `mariadb` :frowning_face:
