From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Fri, 19 May 2017 15:20:22 +0000
Message-ID: <25917.c302732094@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-302732094
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see.  Basically all of the build-time closure bloat comes from gdb, so I think it will be enough to just avoid that dependency.
