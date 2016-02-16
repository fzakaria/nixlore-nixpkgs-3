From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettextWithExpat isn't compatible with git
Date: Tue, 16 Feb 2016 20:24:57 +0000
Message-ID: <13047.c184862504@nixpkgs.nixlore.dev>
In-Reply-To: <13047@nixpkgs.nixlore.dev>
References: <13047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13047#issuecomment-184862504
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script just calls the `gettext` binary from current `$PATH`, which seems a bad thing to do in the first place. We should probably patch that out.
