From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Tue, 13 Oct 2015 19:16:30 +0000
Message-ID: <10351.c147820374@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147820374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setup hooks are executed multiple times if they get into build inputs multiple times &ndash; then the hook gets added twice and run twice.
