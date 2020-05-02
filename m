From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxGTK31: fails with `with Gtk2 = false;`
Date: Sat, 02 May 2020 23:20:48 +0000
Message-ID: <86609.c623028333@nixpkgs.nixlore.dev>
In-Reply-To: <86609@nixpkgs.nixlore.dev>
References: <86609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86609#issuecomment-623028333
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GTK 3.24.20 failure you see is an upstream one and it was fixed via https://github.com/NixOS/nixpkgs/pull/86318 in master.
