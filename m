From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Tue, 22 Oct 2019 21:44:29 +0000
Message-ID: <70909.r305527483@nixpkgs.nixlore.dev>
In-Reply-To: <70909@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#pullrequestreview-305527483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work

```
[3 built, 50 copied (71.2 MiB), 8.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70909
1 package were build:
streamlit
```

would like some tests, but they look more integration oriented, and probably not suitable for a sandbox env

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
