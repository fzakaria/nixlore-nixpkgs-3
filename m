From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] closure-size: move ncurses utilities to $out
Date: Mon, 01 Feb 2016 16:48:23 +0000
Message-ID: <12746.c178063339@nixpkgs.nixlore.dev>
In-Reply-To: <12746@nixpkgs.nixlore.dev>
References: <12746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12746#issuecomment-178063339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I typically wasn't splitting such tiny outputs because each output brings some overhead &ndash; more inodes, entries in the database, larger risk of not being found, etc.
