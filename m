From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_original: 8d -> 9c
Date: Fri, 20 Apr 2018 04:14:24 +0000
Message-ID: <37476.c382969748@nixpkgs.nixlore.dev>
In-Reply-To: <37476@nixpkgs.nixlore.dev>
References: <37476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37476#issuecomment-382969748
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The only difference is they've deleted a file called ".directory" that contained

```
[URL properties]
IconSize=0
```

Seems safe to update.
