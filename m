From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zotero cannot open file chooser dialog
Date: Sun, 29 Mar 2020 21:05:04 +0000
Message-ID: <83699.c605701362@nixpkgs.nixlore.dev>
In-Reply-To: <83699@nixpkgs.nixlore.dev>
References: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699#issuecomment-605701362
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes, it is strange that `wrapGAppsHook` is listed in `buildInputs` - it should definitely go in `nativeBuildInputs`, however, this does not seem to fix the problem (neither does @worldofpeace's suggestion)
