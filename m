From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libmspack does not download
Date: Sun, 26 Jan 2014 08:25:04 +0000
Message-ID: <1598.c33311984@nixpkgs.nixlore.dev>
In-Reply-To: <1598@nixpkgs.nixlore.dev>
References: <1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1598#issuecomment-33311984
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Hopefully a workaround..
- `usr@lcl $ nix-prefetch-url http://www.cabextract.org.uk/libmspack/libmspack-0.4alpha.tar.gz` Returns 406
- download with wget(you did this)
- install file, assuming you are in the same directory as the downloaded file
  - `usr@lcl $ nix-prefetch-url file://libmspack-0.4alpha.tar.gz``
  - for absolute paths you use `file:///with/the/absolute/path`
