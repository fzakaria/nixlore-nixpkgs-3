From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Thu, 28 Mar 2013 23:30:22 +0000
Message-ID: <386.c15621562@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15621562
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it shouldn't make it worse. I'll post a pull request for this, perhaps together with enabling perl's doCheck. This is a stdenv change (of course), so it may take some time to get into master.
