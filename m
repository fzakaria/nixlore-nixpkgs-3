From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 4.0 -> 4.2, qt4 -> qt5
Date: Thu, 05 May 2016 10:03:43 +0000
Message-ID: <15233.c217116858@nixpkgs.nixlore.dev>
In-Reply-To: <15233@nixpkgs.nixlore.dev>
References: <15233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15233#issuecomment-217116858
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I don't have it I get this:
`qjackctl.cpp:72:23: fatal error: X11/Xatom.h: No such file or directory`

I removed xlibs from the signature, was a mistake.
