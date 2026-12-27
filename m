From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.6.9 -> 2.6.11
Date: Sun, 27 Dec 2026 20:12:51 +0000
Message-ID: <597534.c8129445255@nixpkgs.nixlore.dev>
In-Reply-To: <597534@nixpkgs.nixlore.dev>
References: <597534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597534#issuecomment-8129445255
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227201251.9G1GD7qImN_xKiUR8639fpUT4XFnbLof-CkhcPODiaA@z>

> Doesn't this break SBCL 2.6.9 at least? It also seems to break clx on 2.6.11 and I wanted to compare with 2.6.9 and couldn't

ohh yeah makes sense actually, since as you said this syntax was only introduced in 2.6.11.

Side note: opportunity to include both builds in the passthru.tests?
