From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix compilation on SmartOS/Illumos
Date: Tue, 19 Jan 2016 15:08:11 +0000
Message-ID: <12477.c172881143@nixpkgs.nixlore.dev>
In-Reply-To: <12477@nixpkgs.nixlore.dev>
References: <12477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12477#issuecomment-172881143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staged, as empty-string variable isn't considered the same as undefined or `null` one.
