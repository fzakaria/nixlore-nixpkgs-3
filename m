From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Mon, 02 Nov 2015 10:11:05 +0000
Message-ID: <10591.c152976857@nixpkgs.nixlore.dev>
In-Reply-To: <10591@nixpkgs.nixlore.dev>
References: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591#issuecomment-152976857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the plugin is _not_ in `/usr/lib/...`, so the source will have to get patched to search on a correct location.
