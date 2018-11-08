From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Thu, 08 Nov 2018 22:27:49 +0000
Message-ID: <48911.c437179062@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-437179062
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, on NixOS with sandbox enabled. Rebuild it today and again the same result (yay determinism). Ran `nix-build -A nodejs-11_x . > build.log 2>&1`. See build.log here: https://gist.github.com/bobvanderlinden/009aa0361e160fb1368d5cae18557b26
