From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: move gobject-introspection to buildInputs
Date: Tue, 11 Feb 2020 03:20:22 +0000
Message-ID: <79780.c584463195@nixpkgs.nixlore.dev>
In-Reply-To: <79780@nixpkgs.nixlore.dev>
References: <79780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79780#issuecomment-584463195
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea. It seems to reference glib-object.h in some places, but otherwise I just followed the pattern of @worldofpeace telling me that I should add `gobject-introspection` as a build input, assuming it would always be one.
