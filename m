From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding mwlib
Date: Sun, 26 Apr 2015 20:03:41 +0000
Message-ID: <7579.c96429052@nixpkgs.nixlore.dev>
In-Reply-To: <7579@nixpkgs.nixlore.dev>
References: <7579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7579#issuecomment-96429052
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this build locally for you. Travis error seems legit for me:
```
File "setup.py", line 11, in <module>
execfile('mwlib/_extversion.py')  # adds 'version' to local namespace
NameError: name 'execfile' is not defined
```
