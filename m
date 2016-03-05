From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sat, 05 Mar 2016 17:48:15 +0000
Message-ID: <13134.c192697882@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-192697882
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried it again on my 15.09 system (where I know I had the problem), but I want to report that on my "unstable"-channel system, installing `shared_mime_info` as a system package does populate `/run/current-system/sw/share/mime/`.

Even still, this seems odd to me, since this package should be a dependency of Thunar, which I have installed. Dependencies shouldn't have to be explicitly installed in order to work, in my opinion.

I'll try this on my 15.09 system soon to get some more information.
