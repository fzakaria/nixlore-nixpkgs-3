From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 10:40:23 +0000
Message-ID: <39057.c381942903@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-381942903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think every package that has icons should depend on `hicolor-icon-theme` (or another icon theme that propagates it).
