From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create compilation database for C/C++ packages
Date: Tue, 22 Jan 2019 10:13:12 +0000
Message-ID: <53832.c456344167@nixpkgs.nixlore.dev>
In-Reply-To: <53832@nixpkgs.nixlore.dev>
References: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832#issuecomment-456344167
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Nix does not have an option to keep sources of built packages even when building without the sandbox, and compilation commands are not of much use without sources.
