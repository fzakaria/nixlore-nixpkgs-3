From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: Add --debug flag to update.py.
Date: Fri, 27 Mar 2020 12:20:44 +0000
Message-ID: <83008.c604969760@nixpkgs.nixlore.dev>
In-Reply-To: <83008@nixpkgs.nixlore.dev>
References: <83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83008#issuecomment-604969760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might also work to get the latest commit:

```
git ls-remote -h https://github.com/NixOS/nixpkgs.git master
1cfd2436e01c347fec26fce0937364ebb51c1e2f        refs/heads/master
```

I don't know though if they also apply the same rate limits on their git api.
