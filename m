From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create glib schema
Date: Mon, 19 Jun 2017 06:00:54 +0000
Message-ID: <26702.c309346137@nixpkgs.nixlore.dev>
In-Reply-To: <26702@nixpkgs.nixlore.dev>
References: <26702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26702#issuecomment-309346137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the setup hook: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glib/setup-hook.sh#L12  There are make flags passed to install gschemas into a different location, etc.
