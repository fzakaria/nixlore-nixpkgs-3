From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediathekview depends on OracleJRE
Date: Thu, 24 Jan 2019 22:32:58 +0000
Message-ID: <54560.c457383762@nixpkgs.nixlore.dev>
In-Reply-To: <54560@nixpkgs.nixlore.dev>
References: <54560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54560#issuecomment-457383762
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   # mediathekview needs JavaFX, which currently only is available inside OracleJRE
  # we might be able to get rid of it, as soon as we have an OpenJRE with OpenJFX included
```
