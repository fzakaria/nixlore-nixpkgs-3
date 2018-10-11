From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 11 Oct 2018 15:55:56 +0000
Message-ID: <41723.c429011057@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-429011057
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, udisks should be the default on non-graphical systems, since you may still want to do things like mount USB sticks in a uniform way. We just shouldn't have insanity like depending on GTK+.
