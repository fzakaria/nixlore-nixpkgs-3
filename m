From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document wrapGAppsHook
Date: Mon, 27 May 2019 23:00:29 +0000
Message-ID: <16285.c496317731@nixpkgs.nixlore.dev>
In-Reply-To: <16285@nixpkgs.nixlore.dev>
References: <16285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-496317731
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just thought I'd leave this comment here for future reference: if you get an error like `ValueError: Namespace Gtk not available` for python gtk applications, try adding `wrapGAppsHook` to propogatedBuildInputs!
