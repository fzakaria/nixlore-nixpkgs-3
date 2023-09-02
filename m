From: "andronat" <andronat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: set GIT_CONFIG_NOSYSTEM
Date: Sat, 02 Sep 2023 03:35:22 +0000
Message-ID: <63774.c1703675501@nixpkgs.nixlore.dev>
In-Reply-To: <63774@nixpkgs.nixlore.dev>
References: <63774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63774#issuecomment-1703675501
X-GitHub-Login: andronat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any news on this? I'm currently blocked by this in GitHub actions as they set:
```
[filter "lfs"]
        clean = git-lfs clean -- %f
        smudge = git-lfs smudge -- %f
        process = git-lfs filter-process
        required = true
```
in: `/etc/gitconfig` by default.
