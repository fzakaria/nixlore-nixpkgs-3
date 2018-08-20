From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.8.1 -> 1.8.3
Date: Mon, 20 Aug 2018 13:30:53 +0000
Message-ID: <45379.c414317142@nixpkgs.nixlore.dev>
In-Reply-To: <45379@nixpkgs.nixlore.dev>
References: <45379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45379#issuecomment-414317142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ tilix
Library libsecret-1.so.0 cannot be loaded, related functionality will not be available
```

it probably wants libsecret in its `LD_LIBRARY_PATH`.
