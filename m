From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Thu, 28 Apr 2016 10:25:30 +0000
Message-ID: <1248.c215379587@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-215379587
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotaseCretagen, what happens when you add

```
127.0.0.1 vbox1
```

to the `hosts` file? Will that prevent the `AAAA` lookup?
