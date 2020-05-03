From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump powershell
Date: Sun, 03 May 2020 03:25:32 +0000
Message-ID: <86423.c623048178@nixpkgs.nixlore.dev>
In-Reply-To: <86423@nixpkgs.nixlore.dev>
References: <86423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86423#issuecomment-623048178
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed: https://github.com/NixOS/nixpkgs/pull/86423/commits/e4bb796e3e16f8186d9ff8ca16bb18134a9345fb

Instructions for a first time reviewer (such as me):
```
git remote add someRandomName  <repo=https://github.com/jonringer/nixpkgs>
git fetch --depth 2 sameRandomName <commitid=e4bb796e3e16f8186d9ff8ca16bb18134a9345fb>
git checkout <commitid=e4bb796e3e16f8186d9ff8ca16bb18134a9345fb >

```
Checking the diffs in vim with whitespace removed shows that the only changes are:

1)  removing the `-f` flag from rm
2) making the file extension platform dependant.

I can confirm that this is fine for Linux.
