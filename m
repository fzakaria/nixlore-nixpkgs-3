From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add packages and support for Parallel Guest Tools
Date: Thu, 20 Nov 2014 13:38:55 +0000
Message-ID: <4929.c63808686@nixpkgs.nixlore.dev>
In-Reply-To: <4929@nixpkgs.nixlore.dev>
References: <4929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4929#issuecomment-63808686
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixos-rebuild switch -I nixpkgs=path/to/your/nixpkgs
```

Also, I think of moving `src` to nixos configuration because of issues like this -- I'll look at this later.
