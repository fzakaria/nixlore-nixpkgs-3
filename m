From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Fri, 29 Jan 2016 11:07:12 +0000
Message-ID: <12602.c176695598@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-176695598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I pushed it to staging without the warning; the hook will just skip silently in these cases. Maybe someone can improve on it some time.
