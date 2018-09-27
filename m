From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 12:56:56 +0000
Message-ID: <47421.c425080256@nixpkgs.nixlore.dev>
In-Reply-To: <47421@nixpkgs.nixlore.dev>
References: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421#issuecomment-425080256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current workaround is to use:

```
services.rspamd.socketActivation = false;
```
