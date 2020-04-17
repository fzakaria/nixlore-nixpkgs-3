From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpleaudio: init at 1.0.4
Date: Fri, 17 Apr 2020 18:59:23 +0000
Message-ID: <85435.r395700455@nixpkgs.nixlore.dev>
In-Reply-To: <85435@nixpkgs.nixlore.dev>
References: <85435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85435#pullrequestreview-395700455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM
```
    File "setup.py", line 42, in <module>
      encoding='utf-8') as f:
  TypeError: 'encoding' is an invalid keyword argument for this function
cannot build derivation '/nix/store/sa2b025wzf4rgvic5x0zvrhqmwxqxmai-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/sa2b025wzf4rgvic5x0zvrhqmwxqxmai-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/85435
1 package failed to build:
python27Packages.simpleaudio

2 package built:
python37Packages.simpleaudio python38Packages.simpleaudio
```
