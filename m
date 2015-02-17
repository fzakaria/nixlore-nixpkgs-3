From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Small fixups on window-managers module
Date: Tue, 17 Feb 2015 08:45:59 +0000
Message-ID: <6378.c74634550@nixpkgs.nixlore.dev>
In-Reply-To: <6378@nixpkgs.nixlore.dev>
References: <6378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6378#issuecomment-74634550
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this must be documented in the release notes. The reason is that if people were first including manually the wm expressions, now they get an error about duplicated options. It's like a backward incompatible change.
