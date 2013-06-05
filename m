From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Submit/craff patches
Date: Wed, 05 Jun 2013 20:00:24 +0000
Message-ID: <582.c19004363@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582#issuecomment-19004363
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why it's necessary to keep Heimdal 1.3.3 around. No other package refers to it -- meaning that version is unused in Nixpkgs. It is our policy to delete these kind of obsolete versions because they'll tend to bit-rot away anyway. Is anyone aware of a reason why anyone might want to prefer version 1.3.x over 1.5.x?

In any case, the files for the heimdal expressions should follow a consistent version scheme, i.e. the file for version 1.3.x should have a version number suffix attached, like the other one has.
