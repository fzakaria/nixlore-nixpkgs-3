From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Enable X86_AMD_PLATFORM_DEVICE
Date: Sun, 08 Sep 2019 17:35:12 +0000
Message-ID: <68312.c529224724@nixpkgs.nixlore.dev>
In-Reply-To: <68312@nixpkgs.nixlore.dev>
References: <68312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68312#issuecomment-529224724
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on AArch64:

```
...
warning: unused option: X86_AMD_PLATFORM_DEVICE
...
```

Among other options. So it looks like it's fine on non-x86 to keep the option as `yes`.
