From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix .deepOverride on poppler, glib by moving the default derivation into callPackage call
Date: Sat, 26 Oct 2013 11:57:34 +0000
Message-ID: <1115.c27144861@nixpkgs.nixlore.dev>
In-Reply-To: <1115@nixpkgs.nixlore.dev>
References: <1115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1115#issuecomment-27144861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, no hashes change, etc. Pushed.

I'm a bit unsure about the overriding methods and how to behave not to break them. Are these documented somewhere?
