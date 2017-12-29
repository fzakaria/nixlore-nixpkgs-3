From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Fri, 29 Dec 2017 00:03:30 +0000
Message-ID: <33146.c354377331@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354377331
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm the comments claim that this is not a problem one NixOS. However, I am running NixOS, did install the package using `nix-env`, and still I see this problem unless I correct it as I am doing in this patch. Clearly there's something else wrong.

Grepping for `QT_QPA_PLATFORM_PLUGIN_PATH` in `nixpkgs` suggests a couple other packages doing this as well.
