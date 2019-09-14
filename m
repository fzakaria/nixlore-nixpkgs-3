From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arc-theme depends on gnome-shell
Date: Sat, 14 Sep 2019 11:50:37 +0000
Message-ID: <65779.c531473412@nixpkgs.nixlore.dev>
In-Reply-To: <65779@nixpkgs.nixlore.dev>
References: <65779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65779#issuecomment-531473412
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this actually didn't circumvent the issue of depending on gnome-shell at build-time.

You'd have to never touch the `gnome-shell` attribute, though I really don't think it's necessary.
