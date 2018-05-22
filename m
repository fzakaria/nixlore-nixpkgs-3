From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: resolvconf updating incorrectly
Date: Tue, 22 May 2018 13:58:37 +0000
Message-ID: <40727.c391000367@nixpkgs.nixlore.dev>
In-Reply-To: <40727@nixpkgs.nixlore.dev>
References: <40727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40727#issuecomment-391000367
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take it back it seems to be directly related to having docker instances running and 
```
networking.useHostResolvConf = true;
```
being present in config
