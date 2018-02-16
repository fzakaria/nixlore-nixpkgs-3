From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent: 2.6.6 -> 2.6.9
Date: Fri, 16 Feb 2018 18:02:19 +0000
Message-ID: <35033.c366311800@nixpkgs.nixlore.dev>
In-Reply-To: <35033@nixpkgs.nixlore.dev>
References: <35033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35033#issuecomment-366311800
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine:
```
checking for references to /tmp/nix-build-buildkite-agent-2.6.9.drv-0 in /nix/store/9pzysxn3jzrqj8gnjbrbvh3v6i2m79jk-buildkite-agent-2.6.9...
```

I think it might be finding `/build` due to the name of this package.
