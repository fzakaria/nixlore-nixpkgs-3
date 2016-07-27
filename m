From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust1git: 2016-04-27 -> 2016-07-19
Date: Wed, 27 Jul 2016 17:44:07 +0000
Message-ID: <17282.c235663326@nixpkgs.nixlore.dev>
In-Reply-To: <17282@nixpkgs.nixlore.dev>
References: <17282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17282#issuecomment-235663326
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas hmm, I'm sorry, I can't figure it out.
It probably has to do with the lines that are like:

```
/nix/store/qckyssj04539sq8ydha8fa06lfvyasc4-faust2jaqt-2.0-a41/bin/faust2jaqt: line 5: export: `/nix/store/dsb90n5lhjlb92qw7vivdl6w8sx88djr-gst-plugins-base-0.10.36/include': not a valid identifier
```

But that doesn't help much, does it?
