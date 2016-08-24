From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: revert default back to go_1_6
Date: Wed, 24 Aug 2016 18:31:30 +0000
Message-ID: <17967.c242164641@nixpkgs.nixlore.dev>
In-Reply-To: <17967@nixpkgs.nixlore.dev>
References: <17967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17967#issuecomment-242164641
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
go = if stdenv.isDarwin then self.go_1_6 else self.go_1_7;
```
