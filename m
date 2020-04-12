From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Sun, 12 Apr 2020 16:58:46 +0000
Message-ID: <85021.r391876432@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#pullrequestreview-391876432
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs just fine, but I get no sound, and the following is printed:

```
ALSA lib dlmisc.c:285:(snd1_dlobj_cache_get) Cannot open shared library /nix/store/gac5607idcq82hmlr2filyjlygizwgky-alsa-lib-1.1.9/lib/alsa-lib/libasound_module_pcm_pulse.so ((null): /nix/store/gac5607idcq82hmlr2filyjlygizwgky-alsa-lib-1.1.9/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
```

Could just be a quirk of me not being on NixOS, though. I'd recommend finding someone else to verify or refute my claim.
