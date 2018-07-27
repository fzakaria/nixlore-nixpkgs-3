From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: init at 3.4
Date: Fri, 27 Jul 2018 12:47:20 +0000
Message-ID: <44017.c408408545@nixpkgs.nixlore.dev>
In-Reply-To: <44017@nixpkgs.nixlore.dev>
References: <44017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44017#issuecomment-408408545
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it is [pretty rare](https://repology.org/metapackages/?search=android-file-transfer) for a package repository to have something called "android-file-transfer-qt". Generally we try to respect the defaults of the upstream software, so in this case, it looks like the default is to provide the graphical program, so I'd recommend having it turned on. But, it would also be okay to plan to add that later if it is much harder to package it.

Keep in mind people can reuse or override this expression later, so providing optional arguments to the package isn't necessary.
