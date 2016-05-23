From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Mon, 23 May 2016 17:26:23 +0000
Message-ID: <15571.c221038014@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-221038014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message is in every build log, but it doesn't make the builds fail. Perhaps just the `if` fails or something...
