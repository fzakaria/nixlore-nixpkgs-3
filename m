From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] make libusb1 dependencies explicit
Date: Fri, 24 Apr 2020 22:24:22 +0000
Message-ID: <85965.c619263901@nixpkgs.nixlore.dev>
In-Reply-To: <85965@nixpkgs.nixlore.dev>
References: <85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85965#issuecomment-619263901
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mostly annoyed by the "local aliasing" inside top-level.nix, and pushed this down to individual derivations. I'm not aware of these renames. Happy to close this PR, if it's obsolete.
