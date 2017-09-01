From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pinentry: add GNOME frontend
Date: Fri, 01 Sep 2017 15:35:35 +0000
Message-ID: <27468.c326612528@nixpkgs.nixlore.dev>
In-Reply-To: <27468@nixpkgs.nixlore.dev>
References: <27468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27468#issuecomment-326612528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

It looks like it previously built `pinentry_qt` on Darwin successfully just because the qt4 target was not enabled due to invalid configure argument. Should I limit the platforms to just linux for `pinentry_qt`?
