From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sat, 05 Jan 2019 14:08:43 +0000
Message-ID: <53449.c451658724@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-451658724
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the new patches miss these two lines at the top:

```patch
diff --git a/onchaind/onchaind.c b/onchaind/onchaind.c
index 26dc39a41..c5065bc97 100644
```
