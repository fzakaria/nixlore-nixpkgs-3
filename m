From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Tue, 03 Nov 2020 13:53:45 +0000
Message-ID: <45492.c721129025@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-721129025
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By now there is an option `programs.steam.enable = true;`
but it does not change the file handle limit. Might be an option to add it
