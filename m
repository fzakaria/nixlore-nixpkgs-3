From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace magic sed for Python argv[0] with a python wrapper.
Date: Sun, 28 May 2017 07:50:32 +0000
Message-ID: <11168.c304498892@nixpkgs.nixlore.dev>
In-Reply-To: <11168@nixpkgs.nixlore.dev>
References: <11168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11168#issuecomment-304498892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a solution where we use `sitecustomize.py` to load and set `sys.argv[0]` from an environment variable https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303389305.
