From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Wed, 14 Mar 2018 21:20:50 +0000
Message-ID: <36927.c373178812@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373178812
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing I'm wondering about is: In which case is an archive created even if borg exits with a non-zero exit code? Afaik, the only possibility is an exit code of 1, i.e. a warning, because in case of a failure, no archive should be created: http://borgbackup.readthedocs.io/en/stable/usage/general.html#return-codes
However, I have no idea what could lead to that exit code.
