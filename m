From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport: Disable firefox vlc 1803
Date: Sun, 12 Aug 2018 11:05:04 +0000
Message-ID: <44931.c412335210@nixpkgs.nixlore.dev>
In-Reply-To: <44931@nixpkgs.nixlore.dev>
References: <44931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44931#issuecomment-412335210
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have any infrastructure to support that at all? We'd need some way to actually evaluate possibly-existing-but-no-longer-active configuration and throw an error on that.
