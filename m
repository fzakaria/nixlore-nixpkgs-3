From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress-full, nixos.qt5.full, and qtquickcontrols conflict
Date: Fri, 14 Dec 2018 05:17:24 +0000
Message-ID: <51989.c447216444@nixpkgs.nixlore.dev>
In-Reply-To: <51989@nixpkgs.nixlore.dev>
References: <51989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51989#issuecomment-447216444
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel

This sounds like a widespread Qt packaging issue to me, is there a reason why the whole `/lib/qt5-11` directory is duplicated? (the conflict was also reported to trigger between `dwarf-fortress-full` and `qtdeclarative` on IRC, so the issue is not just installing `qt5.full`)
