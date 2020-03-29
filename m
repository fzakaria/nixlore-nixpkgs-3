From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zotero cannot open file chooser dialog
Date: Sun, 29 Mar 2020 18:50:39 +0000
Message-ID: <83699.c605682157@nixpkgs.nixlore.dev>
In-Reply-To: <83699@nixpkgs.nixlore.dev>
References: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699#issuecomment-605682157
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu can you see if adding `wrapGAppsHook` to `nativeBuildInputs` fixes this, and file a PR if it does?
