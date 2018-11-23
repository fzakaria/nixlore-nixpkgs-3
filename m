From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cassandra does not connect to service
Date: Fri, 23 Nov 2018 15:37:52 +0000
Message-ID: <50954.c441270430@nixpkgs.nixlore.dev>
In-Reply-To: <50954@nixpkgs.nixlore.dev>
References: <50954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50954#issuecomment-441270430
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I can work around this by adding:
```
    extraConfig = {
      start_native_transport = true;
    };
```
