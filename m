From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.7 -> 0.6.8
Date: Tue, 03 Jul 2018 19:49:37 +0000
Message-ID: <42930.c402272980@nixpkgs.nixlore.dev>
In-Reply-To: <42930@nixpkgs.nixlore.dev>
References: <42930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42930#issuecomment-402272980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42930&attempt_id=eb387874-6777-4a8b-b6ee-4a7fef168bd7)

Attempted: xonsh

Partial log (click to expand)
```

/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/lib/python3.6/subprocess.py:871: TimeoutExpired
=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 12 failed, 2992 passed, 18 skipped, 4 deselected, 1 warnings in 1346.29 seconds
builder for '/nix/store/9lsgxj642dvmpp61a1kznrakq7f4vlwx-xonsh-0.6.8.drv' failed with exit code 1
error: build of '/nix/store/9lsgxj642dvmpp61a1kznrakq7f4vlwx-xonsh-0.6.8.drv' failed
```
