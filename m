From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: add missing dependency on 'file'
Date: Tue, 31 Jul 2018 09:29:31 +0000
Message-ID: <43985.c409157338@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985#issuecomment-409157338
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
# branch of from the release branch
$ git checkout release-18.03
# create a new local branch based on that
$ git checkout -b less-pipe-backport
# cherry pick the commits that were merged in nixpkgs master
$ git cherry-pick -x <commits-from-master...>
# upload to your own nixpkgs fork
$ git push origin less-pipe-backport
```
and then open a pull request for your `less-pipe-backport` branch.
