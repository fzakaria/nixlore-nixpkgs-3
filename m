From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 31 May 2020 05:19:59 +0000
Message-ID: <87258.c636423849@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-636423849
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

code-server 3.4.0 is out now.

BTW when updating to 3.4.0, the `lib/vscode/build/builtInExtensions.json` file is gone and the data was migrated into `lib/vscode/product.json`. You’ll likely need to use something like `jq` to modify the file as needed, if you don’t want to maintain a patch.
