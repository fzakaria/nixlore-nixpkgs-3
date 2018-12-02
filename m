From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 05:49:56 +0000
Message-ID: <51363.r180548594@nixpkgs.nixlore.dev>
In-Reply-To: <51363@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#pullrequestreview-180548594
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you separate your commands, with comments, into groups like:

* moving desktop files
* moving icons
* correcting content of desktop files

Without that visual hierarchy (or something similar) it's kind of thick to read.

Also why not using `substituteInPlace` instead of sed directly?
