From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add upstream patch to revert jansson
Date: Tue, 21 Aug 2018 19:33:34 +0000
Message-ID: <45409.c414794952@nixpkgs.nixlore.dev>
In-Reply-To: <45409@nixpkgs.nixlore.dev>
References: <45409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45409#issuecomment-414794952
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, upstream has reverted their move from yajl to jansson because apparently there were some major issues. But they have not released a fixed version yet. So either we apply these many patches (I don't like committing a 2550 line patch file to our repo) or we undo our attempts to fix it and revert to 4.5.0.
