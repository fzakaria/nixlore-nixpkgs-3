From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:13:40 +0000
Message-ID: <78880.c1004757313@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004757313
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Does the firefox nixpkg still need a change?

After I manually fix the config:

```
> spd-say -L
# Lists all voices correctly from espeak-ng
```

But firefox still has empty voice list at http://mdn.github.io/web-speech-api/speak-easy-synthesis/
