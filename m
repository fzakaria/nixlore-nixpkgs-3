From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchGit does not find private git repo
Date: Fri, 12 Jul 2019 00:26:22 +0000
Message-ID: <35383.c510699821@nixpkgs.nixlore.dev>
In-Reply-To: <35383@nixpkgs.nixlore.dev>
References: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383#issuecomment-510699821
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess do you know how this works on local NixOS? I have the proper key in `/home/$USER/.ssh/id_rsa`, but when I run `nix-build` as that user, fetchgit fails with: 
```
Could not create directory '/var/empty/.ssh'.
Host key verification failed.
fatal: Could not read from remote repository.
```

more info in: https://github.com/NixOS/nixpkgs/issues/43583#issuecomment-510665973
