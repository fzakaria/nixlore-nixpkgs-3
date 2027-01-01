From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Fri, 01 Jan 2027 00:14:30 +0000
Message-ID: <565511.rc5113680143@nixpkgs.nixlore.dev>
In-Reply-To: <565511.patch.aebfd3d77652@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev> <565511.patch.aebfd3d77652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#discussion_r5113680143
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101001430.gwxdacno0W1GMnckR1TDgM3RmZUEOqcQSa2WTD-kTyA@z>

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

Makes sense. Can you add links to gettext and bash bug reports so that we can later follow up and remove this hack?
