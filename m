From: "aklt" <aklt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Wed, 17 Aug 2016 11:30:34 +0000
Message-ID: <17650.c240385246@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-240385246
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried running

```
nix-build  --option build-use-chroot true -A rox-filer
```

and the package builds ok, which makes me wonder.   What is the error you are getting?
