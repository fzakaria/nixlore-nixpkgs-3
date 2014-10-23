From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pidgin wrapper and a patch to look for plugins
Date: Thu, 23 Oct 2014 10:40:35 +0000
Message-ID: <4577.c60220949@nixpkgs.nixlore.dev>
In-Reply-To: <4577@nixpkgs.nixlore.dev>
References: <4577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4577#issuecomment-60220949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not look good, IMHO. My understanding: you rebuild the whole pidgin when changing plugins, and you wrap the **original** executable passed into the overriden derivation.
