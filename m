From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On system with nsscache required "cannot find name for user"
Date: Sun, 04 Mar 2018 16:14:37 +0000
Message-ID: <36297.c370241248@nixpkgs.nixlore.dev>
In-Reply-To: <36297@nixpkgs.nixlore.dev>
References: <36297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36297#issuecomment-370241248
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, we enable NSCD and set `system.nssModules` which adds such packages to nscd's LD_LIBRARY_PATH.
