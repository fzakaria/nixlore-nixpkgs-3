From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 12 Sep 2013 10:46:06 +0000
Message-ID: <834.c24309302@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-24309302
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, the nice thing about `buildEnv` is that I can set `$PYTHONHOME` to `$out` to make Python find all libraries that are part of the collection. If I use `propagatedUserEnvPackages` instead, that won't be possible any more, right?
