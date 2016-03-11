From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Fri, 11 Mar 2016 17:07:12 +0000
Message-ID: <13134.c195457384@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-195457384
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, installing `shared_mime_info` explicitly in `systemPackages` on my 15.09 system does create `/run/current-system/sw/share/mime/packages/freedesktop.org.xml`, although nothing else exists in `/run/current-system/sw/share/mime` besides that.

I still am not aware of how to manually add a `postBuild` for `systemPackages`.
