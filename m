From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt: Title generator don't work
Date: Wed, 13 Feb 2019 05:37:42 +0000
Message-ID: <32898.c463066523@nixpkgs.nixlore.dev>
In-Reply-To: <32898@nixpkgs.nixlore.dev>
References: <32898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32898#issuecomment-463066523
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now i can select one theme, but then no other.

`PermissionError: [Errno 13] Permission denied: '/home/davidak/.openshot_qt/title/temp.svg'
`

```
[davidak@X230:~]$ ll /home/davidak/.openshot_qt/title/temp.svg
-r--r--r-- 1 davidak users 20661 13. Feb 06:35 /home/davidak/.openshot_qt/title/temp.svg
```

That's probably due to nix store being read only.
