From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nylas-mail-bin: drop package which is no longer supported upstream
Date: Sun, 11 Aug 2019 21:51:53 +0000
Message-ID: <66478.r273480980@nixpkgs.nixlore.dev>
In-Reply-To: <66478@nixpkgs.nixlore.dev>
References: <66478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66478#pullrequestreview-273480980
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
$ nix-build -A nylas-mail-bin                                                                                                                                        
error: deprecated in 2019-09-11: abandoned by upstream
```

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
