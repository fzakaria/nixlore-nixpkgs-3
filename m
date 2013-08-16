From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Fri, 16 Aug 2013 14:27:01 +0000
Message-ID: <834.c22768784@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-22768784
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may want to use propagatedUserEnvPackages instead of buildEnv. That allows the wrapper to propagate packages into the user environment without needing an additional symlink tree.
