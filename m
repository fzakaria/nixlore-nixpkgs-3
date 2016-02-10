From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pijul is broken in every version - source repo disappeared
Date: Wed, 10 Feb 2016 21:08:41 +0000
Message-ID: <12924.c182582685@nixpkgs.nixlore.dev>
In-Reply-To: <12924@nixpkgs.nixlore.dev>
References: <12924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12924#issuecomment-182582685
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mkdir temp; cd temp
darcs clone https://pijul.org
darcs show tags
```

They removed the 0.1 tag, it seems. Will send a PR to bump to 0.2.
