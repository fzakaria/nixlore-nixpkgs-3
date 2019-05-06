From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 2019-05-03
Date: Mon, 06 May 2019 14:16:41 +0000
Message-ID: <58312.c489637008@nixpkgs.nixlore.dev>
In-Reply-To: <58312@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312#issuecomment-489637008
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MicrosoftTakeover This needs to use `libsForQt5.callPackage` (https://nixos.org/nixpkgs/manual/#ssec-qt-applications), the rest is minor.
