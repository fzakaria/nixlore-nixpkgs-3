From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: result symlink stops buildPythonPackage
Date: Mon, 21 Mar 2016 13:46:36 +0000
Message-ID: <14043.c199287168@nixpkgs.nixlore.dev>
In-Reply-To: <14043@nixpkgs.nixlore.dev>
References: <14043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14043#issuecomment-199287168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The effect should be that the symlink _itself_ is touched instead of its target (no removals such as in your work-around). A quick search suggested that Linux and Darwin does support that.
