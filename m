From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 10:58:40 +0000
Message-ID: <586.c18902083@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18902083
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But /run/current-system doesn't make sense on non-NixOS systems. What should it point to?

Anyway, /run/current-system is a NixOS-ism that we shouldn't be exporting to other systems.
