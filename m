From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: 1.10.0 -> 1.10.1
Date: Tue, 14 Apr 2020 19:43:30 +0000
Message-ID: <85245.c613644248@nixpkgs.nixlore.dev>
In-Reply-To: <85245@nixpkgs.nixlore.dev>
References: <85245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85245#issuecomment-613644248
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound/Music does not work for me after the change.

```
$ openttd
ALSA lib pulse.c:242:(pulse_connect) PulseAudio: Unable to connect: Connection refused
```

It works fine (with 0.10.0) before the change to SDL2.
