From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure glibc uses bash for system()
Date: Fri, 04 Apr 2014 01:05:00 +0000
Message-ID: <236.c39522824@nixpkgs.nixlore.dev>
In-Reply-To: <236@nixpkgs.nixlore.dev>
References: <236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236#issuecomment-39522824
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC @edolstra is currently not in favor of any patching to `system` other than possibly making it use `PATH` instead of directly calling `/bin/sh`, so closing this for now.
