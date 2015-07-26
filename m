From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS closure size increase
Date: Sun, 26 Jul 2015 12:05:26 +0000
Message-ID: <8990.c124975914@nixpkgs.nixlore.dev>
In-Reply-To: <8990@nixpkgs.nixlore.dev>
References: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990#issuecomment-124975914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separate building of poppler parts is a problem; maybe with some extra amount of work it could be fixed. c0d5cd0ff9 Therefore, we either get a bloat in space or in build-time dependencies (qt4, qt5).
