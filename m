From: "alevy" <alevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: 4.0.0 -> 5.0.0
Date: Wed, 22 Apr 2020 13:11:06 +0000
Message-ID: <85770.c617769951@nixpkgs.nixlore.dev>
In-Reply-To: <85770@nixpkgs.nixlore.dev>
References: <85770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85770#issuecomment-617769951
X-GitHub-Login: alevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size before:

```bash
$ nix path-info -S /nix/store/d2ifz858d5459rpvlk2m9qrldc5qsdhn-zulip-4.0.0
/nix/store/d2ifz858d5459rpvlk2m9qrldc5qsdhn-zulip-4.0.0  2943080672
```

Closure size after:

```bash
$ nix path-info -S /nix/store/7vfz0i3k5nnh1gcqsi1gc2s58is1w5x8-zulip-5.0.0
/nix/store/7vfz0i3k5nnh1gcqsi1gc2s58is1w5x8-zulip-5.0.0  2996521264
```
