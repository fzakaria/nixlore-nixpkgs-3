From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Broken URL, latest version depends on unpackaged qt56.webengine
Date: Mon, 03 Oct 2016 18:53:26 +0000
Message-ID: <17524.c251192784@nixpkgs.nixlore.dev>
In-Reply-To: <17524@nixpkgs.nixlore.dev>
References: <17524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17524#issuecomment-251192784
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone tried binpatching the bundled binaries in the zoom package instead of depending on system qt?  That might be an easier solution, and if you're already using binaries it seems like not that much of a sacrifice to just use all the binaries...
