From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Tue, 05 Nov 2019 06:58:39 +0000
Message-ID: <63869.c549689410@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-549689410
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think re-adding

```
Type=simple
Restart=on-failure
```

should be done as I can't see any problem with it.
