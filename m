From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emem: 0.2.29 -> 0.2.30
Date: Mon, 06 Mar 2017 21:53:16 +0000
Message-ID: <23558.c284545562@nixpkgs.nixlore.dev>
In-Reply-To: <23558@nixpkgs.nixlore.dev>
References: <23558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23558#issuecomment-284545562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 That’s odd—the `static/` dir shouldn’t be there. What does the following command return?

```bash
ls $(nix-env --query --out-path emem | awk '{print $2}')
```
