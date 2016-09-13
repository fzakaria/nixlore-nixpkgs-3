From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandb: fix apropos
Date: Tue, 13 Sep 2016 19:55:58 +0000
Message-ID: <18521.c246803737@nixpkgs.nixlore.dev>
In-Reply-To: <18521@nixpkgs.nixlore.dev>
References: <18521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18521#issuecomment-246803737
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build-time deps are often bloated, unfortunately: man-db <- w3m <- xmlto <- opensp <- docbook-xsl <- systemd <- cups <- ...
