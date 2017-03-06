From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pump.io 2.1.1
Date: Mon, 06 Mar 2017 22:07:29 +0000
Message-ID: <23568.c284549377@nixpkgs.nixlore.dev>
In-Reply-To: <23568@nixpkgs.nixlore.dev>
References: <23568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23568#issuecomment-284549377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it can be cherry-picked to 17.03. There is also 3.0 already released: https://github.com/pump-io/pump.io/releases

How do I use pumpio? If I start it from commandline:

```
$ pump
{"name":"pump.io","hostname":"eve","pid":18432,"level":30,"msg":"Listening on 31337 for host 127.0.0.1","time":"2017-03-06T22:06:37.455Z","v":0}
```

it does not open a socket on localhost:31337.
