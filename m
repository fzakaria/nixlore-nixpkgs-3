From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libappindicator-gtk3 to rpath
Date: Fri, 10 May 2019 20:21:25 +0000
Message-ID: <61218.c491418532@nixpkgs.nixlore.dev>
In-Reply-To: <61218@nixpkgs.nixlore.dev>
References: <61218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61218#issuecomment-491418532
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, think plasma also supports Ayatana indicators.

Yes, but if you are referring to the need for:

```
XDG_CURRENT_DESKTOP='Unity
```

That actually has to do with electron (see https://github.com/electron/electron/issues/10427)
