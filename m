From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMAKE_INSTALL_DOCDIR set incorrectly without multiple outputs
Date: Wed, 11 Mar 2020 06:44:19 +0000
Message-ID: <82304.c597469966@nixpkgs.nixlore.dev>
In-Reply-To: <82304@nixpkgs.nixlore.dev>
References: <82304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82304#issuecomment-597469966
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the variable does not seem to be set even with multiple outputs. Which makes sense since there is no configure script.
