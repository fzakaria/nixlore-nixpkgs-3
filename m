From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: idiomatic nix filetype plugin
Date: Fri, 20 Apr 2018 15:40:32 +0000
Message-ID: <39260.c383136658@nixpkgs.nixlore.dev>
In-Reply-To: <39260@nixpkgs.nixlore.dev>
References: <39260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39260#issuecomment-383136658
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Break" is a bit of a strong term. :) Changing tabstop simply makes vim display the file differently than pagers, other editors, or even git (when showing a diff). It's not necessary, either, given expandtab and, yes, softtabstop. I don't use sts, but I can add it! Should be harmless (and maybe I should start using it, anyway).
