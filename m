From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Tue, 06 May 2014 10:53:59 +0000
Message-ID: <2539.c42288321@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539#issuecomment-42288321
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's on btrfs, so for the first time I guess it could be the auto-defrag feature, but after several minutes it's slow again (on hot cache it's fast and reads nothing bigger from disk).

That would be a separate issue in any case...
