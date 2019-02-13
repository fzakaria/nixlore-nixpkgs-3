From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix config breakage introduced for configs using 'false'
Date: Wed, 13 Feb 2019 17:11:04 +0000
Message-ID: <55628.c463284052@nixpkgs.nixlore.dev>
In-Reply-To: <55628@nixpkgs.nixlore.dev>
References: <55628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55628#issuecomment-463284052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it was unlucky to run on a day when many darwin binaries are missing for nixpkgs master.  EDIT: after all, it was _your_ merge that caused it (curl) ;-)
