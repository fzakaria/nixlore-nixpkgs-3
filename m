From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.crc32c: init at 2.0
Date: Tue, 07 Jan 2020 23:21:35 +0000
Message-ID: <77283.r339568352@nixpkgs.nixlore.dev>
In-Reply-To: <77283@nixpkgs.nixlore.dev>
References: <77283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77283#pullrequestreview-339568352
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the commit message should still point to an installable:

version of python doesn't matter unless that version is unsupported.
```
pythonPackages.crc32c: init at 2.0
```

I can't remember the reason, but generally aligning the equal signs is not preferred. I think it was for automated scripts which may not preserve white-space. But can't remmber exactly

I guess 2-3 nits, otherwise LGTM

```
https://github.com/NixOS/nixpkgs/pull/77283
3 package were built:
python27Packages.crc32c python37Packages.crc32c python38Packages.crc32c
```
