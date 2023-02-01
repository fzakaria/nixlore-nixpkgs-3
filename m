From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: automatically create the .snapshots subvolume with correct permissions
Date: Wed, 01 Feb 2023 14:20:58 +0000
Message-ID: <78046.c1412140835@nixpkgs.nixlore.dev>
In-Reply-To: <78046@nixpkgs.nixlore.dev>
References: <78046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78046#issuecomment-1412140835
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
IO Error (open failed path://.snapshots errno:2 (No such file or directory)).
```

It looks like this PR can fix this bug?
