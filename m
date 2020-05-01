From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Fri, 01 May 2020 16:10:09 +0000
Message-ID: <85021.r404246675@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#pullrequestreview-404246675
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really approve this because I still don't get audio on my Arch+Nix system. But it builds fine and runs fine apart from that.

```
ALSA lib dlmisc.c:283:(snd_dlobj_cache_get0) Cannot open shared library /nix/store/i58krnmjdd5aq47jxxljz99csk91v1s8-alsa-lib-1.2.2/lib/alsa-lib/libasound_module_pcm_pulse.so ((null): /nix/store/i58krnmjdd5aq47jxxljz99csk91v1s8-alsa-lib-1.2.2/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
```

---

LGTM, otherwise.

```
[5 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/85021
1 package built:
osu-lazer
```

---

EDIT: Also, please update the PR title again ;)
