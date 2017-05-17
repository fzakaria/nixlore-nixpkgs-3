From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Wed, 17 May 2017 06:33:23 +0000
Message-ID: <25609.c301998854@nixpkgs.nixlore.dev>
In-Reply-To: <25609@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#issuecomment-301998854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's up to you if you want to support i686 or not. I wouldn't bother with it and just add
```
meta.broken = stdenv.isi686;
```
