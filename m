From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcb: enable XKB extension
Date: Mon, 15 Jul 2013 09:22:34 +0000
Message-ID: <754.c20959062@nixpkgs.nixlore.dev>
In-Reply-To: <754@nixpkgs.nixlore.dev>
References: <754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/754#issuecomment-20959062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it does look good. And I could find no reason not to have the XKB XCB extension enabled.

So into x-updates immediately and into master some time later with other updates? It's used by cairo and mesa, so practically all X programs will need to be recompiled.
