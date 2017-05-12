From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.6 -> 0.9.7
Date: Fri, 12 May 2017 14:07:45 +0000
Message-ID: <25738.c301086400@nixpkgs.nixlore.dev>
In-Reply-To: <25738@nixpkgs.nixlore.dev>
References: <25738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25738#issuecomment-301086400
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I do not see the `version` update from `0.9.6` to `0.9.7` in  `pkgs/development/tools/build-managers/buildbot/default.nix`, only the `sha256` update. Did you forget to commit it?

There is this also a note in `pkgs/development/tools/build-managers/buildbot/default.nix`:

```nix
      # Remove this line after next update. See
      # https://github.com/buildbot/buildbot/commit/e7fc8c8eba903c2aa6d7e6393499e5b9bffc2334
      rm -fv buildbot/test/unit/test_mq_wamp.py
```

Have you tried re-enabeling this test?
