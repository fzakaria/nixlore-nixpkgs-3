From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler: hash mismatch of source
Date: Mon, 03 Aug 2015 06:47:54 +0000
Message-ID: <6326.c127142680@nixpkgs.nixlore.dev>
In-Reply-To: <6326@nixpkgs.nixlore.dev>
References: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326#issuecomment-127142680
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what `fetchgit` with `leaveDotGit` currently does: #8567.
