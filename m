From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Boot Logs
Date: Tue, 16 May 2017 22:50:01 +0000
Message-ID: <25820.c301937304@nixpkgs.nixlore.dev>
In-Reply-To: <25820@nixpkgs.nixlore.dev>
References: <25820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25820#issuecomment-301937304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for earlier boots?

```
$ sudo journalctl -b -1
$ sudo journalctl -b -2
```
