From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.1.3 -> 3.1.4
Date: Mon, 20 Jan 2020 12:53:11 +0000
Message-ID: <78086.c576261395@nixpkgs.nixlore.dev>
In-Reply-To: <78086@nixpkgs.nixlore.dev>
References: <78086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78086#issuecomment-576261395
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue appears to be related to mongodb on aarch64:

```
machine # [   12.502306] systemd[1]: mongodb.service: Control process exited, code=dumped, status=11/SEGV
```

This seems to be a known issue, something similar is reported in #75133.

As this isn't graylog-related, the update should be good to go :+1:
