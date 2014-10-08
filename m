From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mark monotone-viz as broken
Date: Wed, 08 Oct 2014 19:05:26 +0000
Message-ID: <4424.c58409852@nixpkgs.nixlore.dev>
In-Reply-To: <4424@nixpkgs.nixlore.dev>
References: <4424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4424#issuecomment-58409852
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now fails with

```
+ echo 'selector c3fdb3af1c7c89989c7da8062bb62203f2aaccf0 does not match any revision'
selector c3fdb3af1c7c89989c7da8062bb62203f2aaccf0 does not match any revision

...

+ echo 'Needed revision still not found. Exiting'
Needed revision still not found. Exiting
```
