From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 12:36:07 +0000
Message-ID: <42325.c399088409@nixpkgs.nixlore.dev>
In-Reply-To: <42325@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#issuecomment-399088409
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already discussed in with @Mic92 about the issue of finding `mklatex`, but it seems like a common thing to leave providing that binary to the user, since we don't want to decide for them which latex distribution they want to use.

Some other packages provide a `texLive` argument where you can pass it in, but since we don't actually need it for building it seemed overkill.
