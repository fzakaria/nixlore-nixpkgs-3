From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Thu, 09 Nov 2017 23:52:46 +0000
Message-ID: <3192.c343330412@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-343330412
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact we already solve this with symlinks for dynamic files, for example:

```
lrwxrwxrwx 5 root root 13 Jan  1  1970 /etc/static/cups -> /var/lib/cups
```

(and yes, I know that I was suposed to work on this, shame on me ;_;)
