From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] jasper: mark as vulnerable
Date: Sun, 01 Dec 2019 13:13:22 +0000
Message-ID: <73586.c560106658@nixpkgs.nixlore.dev>
In-Reply-To: <73586@nixpkgs.nixlore.dev>
References: <73586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586#issuecomment-560106658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not even a MIME issue. With 9aa62321ea9c2f7a355d4c549cf1f803c0283ca8, the `GDK_PIXBUF_MODULE_FILE` variable contains `/nix/store/7scr4i7mvihixg36s8fc1haizf0z5q6p-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache`. If I revert the commit, the setup hook picks up the correct `/nix/store/zgkp40x5h1rpf3ajyhwnr7rvaa0px8zz-librsvg-2.46.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache`.
