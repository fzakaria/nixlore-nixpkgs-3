From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipman: init at 1.0.1
Date: Wed, 25 Sep 2019 17:18:51 +0000
Message-ID: <69421.c535123629@nixpkgs.nixlore.dev>
In-Reply-To: <69421@nixpkgs.nixlore.dev>
References: <69421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69421#issuecomment-535123629
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2019/09/25 18:17:42 Error running wl-copy: exec: "wl-copy": executable file not found in $PATH
```
Would it make sense to wrap this and add `wl-clipboard` to the path?
