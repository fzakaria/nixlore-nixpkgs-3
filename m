From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 21:21:07 +0000
Message-ID: <82185.c597323789@nixpkgs.nixlore.dev>
In-Reply-To: <82185@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#issuecomment-597323789
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of also removing completely `User` and `Group` and `system.tmpfiles.d` settings, and instead use `StateDirectory` as a way to handle the state. This setup should be supported by systemd, thus avoiding the uid reuse issue :)

As for the force-pushing, do as you feel easiest! Github provides a link on the `force-pushed` words anyway, that allows seeing the diff from before and after a force push, so it's not a big deal :)
