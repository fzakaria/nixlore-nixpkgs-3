From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport: Disable firefox vlc 1803
Date: Sun, 12 Aug 2018 10:55:31 +0000
Message-ID: <44931.c412334701@nixpkgs.nixlore.dev>
In-Reply-To: <44931@nixpkgs.nixlore.dev>
References: <44931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44931#issuecomment-412334701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wonder if these obsoleted nixpkgs config options should be just silently ignored (the current code does that) or if there should be at least a warning printed.
