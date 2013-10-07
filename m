From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Mon, 07 Oct 2013 19:33:04 +0000
Message-ID: <834.c25837986@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25837986
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It confuses matters that I had set PYTHONPATH to /run/current-system/sw/lib/python2.7/site-packages, but now I have unset PYTHONPATH before loading the env, and I have 489 modules in my sys.path for the old version, and 8 in the new version. I'll have a look at myEnvFun to see if I can figure out what's happening.
