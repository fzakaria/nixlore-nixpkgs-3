From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 9.9.0 -> 11.0.0
Date: Mon, 01 May 2017 15:15:19 +0000
Message-ID: <25349.c298352038@nixpkgs.nixlore.dev>
In-Reply-To: <25349@nixpkgs.nixlore.dev>
References: <25349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25349#issuecomment-298352038
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The news for 11.0 says
> There have been several important bug fixes to the HEVC/h.265 and AVC/h.264 parsers. Among the fixed bugs are some that will silently produce invalid files. 

As 10.0 is supposed to have been mainly a bugfix release, I wonder if this means e.g., versions on our release branch are affected by the above bugs. If so we might consider backporting this as well.
