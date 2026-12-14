From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 14 Dec 2026 16:02:25 +0000
Message-ID: <584562.c7705232802@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7705232802
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214160225.5hq_gcZ-Qew0e9QO55XQEDxGKY6s56jERNi-TzBn0sU@z>

seems like it's missing some sandbox paths:

```
/nix/store/a3ll6ys0alf50cznrfcjz7iymh0kqwxa-libdrm-2.4.134/share/libdrm/amdgpu.ids: Permission denied
Permission denied
```
