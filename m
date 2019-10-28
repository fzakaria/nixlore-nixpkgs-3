From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: cannot open links
Date: Mon, 28 Oct 2019 11:56:51 +0000
Message-ID: <71249.c546913617@nixpkgs.nixlore.dev>
In-Reply-To: <71249@nixpkgs.nixlore.dev>
References: <71249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71249#issuecomment-546913617
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I think I know why, do you have 
```
set sandbox none
```
in your `zathurarc`?
