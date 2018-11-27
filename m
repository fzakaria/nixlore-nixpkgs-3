From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container DNS config broken on update
Date: Tue, 27 Nov 2018 04:00:14 +0000
Message-ID: <45450.c441896712@nixpkgs.nixlore.dev>
In-Reply-To: <45450@nixpkgs.nixlore.dev>
References: <45450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45450#issuecomment-441896712
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried putting this in the config section in the container:

```
      networking.useHostResolvConf = true;
```

It didn't help for me.
