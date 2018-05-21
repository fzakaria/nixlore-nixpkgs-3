From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: enable on other platforms
Date: Mon, 21 May 2018 17:07:38 +0000
Message-ID: <40880.c390718473@nixpkgs.nixlore.dev>
In-Reply-To: <40880@nixpkgs.nixlore.dev>
References: <40880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40880#issuecomment-390718473
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it would make more sense if we add it conditionally (something like: `!stdenv.isi686 && stdenv.lib.versionOlder version "1.2.19"`).
Then we could merge it and backport it to stable.

@orivej What do you think of that solution?
