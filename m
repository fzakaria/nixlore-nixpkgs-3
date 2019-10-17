From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Thu, 17 Oct 2019 09:45:31 +0000
Message-ID: <70352.c543096155@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-543096155
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 with the pinentry PR merged (to staging), gpg doesn't pull in GTK or qt on the minimal installer image anymore.

You could rebase on top of that, and see how this affects closure sizes of systemd (and the minimal installation iso image).
