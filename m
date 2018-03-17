From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sat, 17 Mar 2018 14:01:24 +0000
Message-ID: <32536.c373922329@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-373922329
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, my issue seems to have been caused by me having relocated the big parts via symlinks, which stopped working at some point.  I was just confused by the behavior and console reporting errors that didn't look even remotely related.
