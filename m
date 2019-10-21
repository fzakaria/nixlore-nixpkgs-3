From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.16.0 -> 2.17.0
Date: Mon, 21 Oct 2019 12:17:56 +0000
Message-ID: <60625.c544488088@nixpkgs.nixlore.dev>
In-Reply-To: <60625@nixpkgs.nixlore.dev>
References: <60625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60625#issuecomment-544488088
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm if we had a comment like

```nix
  version = "2.16.0"; # nixpkgs-update: no auto update
```

Will it be ignored without having to add it on your blacklist?
That's what I gathered [from this](https://github.com/ryantm/nixpkgs-update/pull/84) but I'd like to be sure. :)
