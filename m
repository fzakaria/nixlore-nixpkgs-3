From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not gpg-sign git commits as git doesn't find `gpg`
Date: Sat, 23 Jan 2016 19:21:18 +0000
Message-ID: <12551.c174213895@nixpkgs.nixlore.dev>
In-Reply-To: <12551@nixpkgs.nixlore.dev>
References: <12551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12551#issuecomment-174213895
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you run:

```
ls -l `which gpg` `which gpg2`
```
