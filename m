From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Fri, 17 Jun 2016 13:20:16 +0000
Message-ID: <15926.c226766862@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-226766862
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've tried to split it to different package some time ago; it seems that GTK support is compiled not into some separate plugin but into Qt itself -- so we can't "split" it.

EDIT: This is for Qt 4.
EDIT2: Actually I have an idea how to do this; I'll try it later when I'm past several deadlines.
