From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages will no longer build with Inkscape 1.0
Date: Tue, 05 May 2020 19:04:01 +0000
Message-ID: <86930.c624246820@nixpkgs.nixlore.dev>
In-Reply-To: <86930@nixpkgs.nixlore.dev>
References: <86930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86930#issuecomment-624246820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `-z`/`--without-gui`, change `--export-png` to `--export-filename` (the name should have `.png` extension) were the changes I encountered so far.
