From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add visual studio code editor
Date: Sun, 03 Apr 2016 07:21:37 +0000
Message-ID: <14418.c204897649@nixpkgs.nixlore.dev>
In-Reply-To: <14418@nixpkgs.nixlore.dev>
References: <14418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14418#issuecomment-204897649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And :+1: for using RPATH instead of $LD_LIBRARY_PATH, as the latter e.g. "relinks" any child processes, etc.
