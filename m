From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox-cli: minor refactoring to play nice with dropbox
Date: Thu, 14 Apr 2016 07:12:05 +0000
Message-ID: <14077.c209795645@nixpkgs.nixlore.dev>
In-Reply-To: <14077@nixpkgs.nixlore.dev>
References: <14077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14077#issuecomment-209795645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: unresolved collisions always cause failure when building the environment, so that _is_ deterministic.
