From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Sun, 27 Dec 2015 13:22:53 +0000
Message-ID: <11156.c167411753@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-167411753
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, it still works for me. A list of derivations in `contents` also works for me. Can I suggest rewording the sentence in `doc/functions.xml:405` to "contents is one or more derivations that will be copied in the new layer of the resulting image."
