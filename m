From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Sat, 15 Feb 2020 15:21:49 +0000
Message-ID: <79707.c586600296@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-586600296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue on first-time install of `plasma5`. Firefox plasma integration works fine while the `desktop` protocol error is still there.

**EDIT** : I have issue with `krunner` also, it seems its does not want to launch correctly at start (keybinding is not opening it). If I launch `krunner` in the terminal, it works but hang on first keystrokes to shows the following output :

```
kf5.kio.core: couldn't create slave: "klauncher said: Unknown protocol 'tags'.\n"
kf5.kio.core: "Unable to create io-slave. klauncher said: Unknown protocol 'tags'.\n"
```

I have the feeling that this is not only the `desktop` protocol that is impacted
