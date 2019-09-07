From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks nix bump
Date: Sat, 07 Sep 2019 12:15:54 +0000
Message-ID: <68258.c529103069@nixpkgs.nixlore.dev>
In-Reply-To: <68258@nixpkgs.nixlore.dev>
References: <68258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68258#issuecomment-529103069
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @Shados . while running the update script I had a few issues because parallel tends to hide the error. I just see: 
```
parallel: This job failed:
convert_pkg cyrussasl '' '' '' '' vcunat
*** error 1: tee -a "$TMP_FILE".
```
without being able to retrieve the error message. I don't know parallel but I wondered if the situation could be improved ?
