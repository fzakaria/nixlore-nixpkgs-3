From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Wed, 14 Sep 2016 12:41:31 +0000
Message-ID: <18535.c247000211@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-247000211
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 Is calibre a GUI program? Maybe it needs the `DISPLAY` environment var, or some other thing like `DBUS_SESSION_BUS_ADDRESS`?
