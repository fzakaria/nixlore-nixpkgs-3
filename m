From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4: enable gtk2 by default
Date: Thu, 13 Apr 2017 15:00:18 +0000
Message-ID: <24861.c293920764@nixpkgs.nixlore.dev>
In-Reply-To: <24861@nixpkgs.nixlore.dev>
References: <24861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24861#issuecomment-293920764
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's perhaps not clear whether to have qt4 depend on gtk2 by default (during runtime).  EDIT: currently the added closure size would be ~33 MB.

BTW, gtk2 doesn't need schemas to display file dialogs, I think, so I expect we won't need any wrapping.
