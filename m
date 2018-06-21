From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 21 Jun 2018 16:49:11 +0000
Message-ID: <41723.c399170663@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399170663
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revert. Even a closure size of 297M is unacceptable. We cannot have a system service like udisks depend on GTK, libX11, etc.
