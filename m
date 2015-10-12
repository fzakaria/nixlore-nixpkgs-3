From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress: game doesn't resize viewport when window is resized
Date: Mon, 12 Oct 2015 15:22:37 +0000
Message-ID: <10027.c147434170@nixpkgs.nixlore.dev>
In-Reply-To: <10027@nixpkgs.nixlore.dev>
References: <10027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10027#issuecomment-147434170
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this issue -- apparently it _does_ resize but only _sometimes_ -- I recall I was able to resize it if I _slowly_ increased the window size, or something like that.
This appears to be a DF (libgraphics) bug, sadly, I've tried to debug this long ago but to no avail.
