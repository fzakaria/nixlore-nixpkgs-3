From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install Jupyterlab with python 3.7
Date: Wed, 24 Apr 2019 13:24:54 +0000
Message-ID: <60154.c486227898@nixpkgs.nixlore.dev>
In-Reply-To: <60154@nixpkgs.nixlore.dev>
References: <60154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60154#issuecomment-486227898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can either apply https://github.com/jupyterlab/jupyterlab/commit/3b8d451e6f9a4c609e60cde5fbb3cc84aae79951 using `fetchpatch` or revert f753a10.
