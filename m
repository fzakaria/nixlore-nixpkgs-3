From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osquery fails to build
Date: Tue, 17 Apr 2018 16:40:18 +0000
Message-ID: <38940.c382061153@nixpkgs.nixlore.dev>
In-Reply-To: <38940@nixpkgs.nixlore.dev>
References: <38940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38940#issuecomment-382061153
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vitiral @cstrahan this is how far I got: https://github.com/Ma27/nixpkgs/tree/fix-osquery

Unfortunately the resulting binary fails with the following error (I don't know to fix):

```
ERROR: something wrong with flag 'flagfile' in file '/build/source/src/gflags.cc'.  One possibility: file '/build/source/src/gflags.cc' is being linked both statically and dynamically into this executable.
```
