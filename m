From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Thu, 02 Apr 2020 08:38:07 +0000
Message-ID: <83909.c607705018@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607705018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also recommend for people often doing these merges to do:

```
$ git config --global rerere.enabled true
```

This way you can already record merge conflict solution up front and they will be replayed once you are doing the actual merge: https://git-scm.com/book/en/v2/Git-Tools-Rerere
