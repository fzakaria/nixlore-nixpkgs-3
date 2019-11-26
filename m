From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Tue, 26 Nov 2019 20:25:44 +0000
Message-ID: <74282.c558803094@nixpkgs.nixlore.dev>
In-Reply-To: <74282@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#issuecomment-558803094
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think there's probably a lot of packages we could either remove/update to not use pygtk.
I believe bleachbit doesn't even need it anymore, so that's one popular application.

Edit: have wip work for this.
