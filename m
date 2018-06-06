From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdk-pixbuf: fix loader.cache on darwin
Date: Wed, 06 Jun 2018 16:15:11 +0000
Message-ID: <41559.c395126901@nixpkgs.nixlore.dev>
In-Reply-To: <41559@nixpkgs.nixlore.dev>
References: <41559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41559#issuecomment-395126901
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this tested? From my debugging it looked like the meson build was generating invalid loader libraries.
