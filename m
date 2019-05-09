From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.37.0 -> 3.37.1
Date: Thu, 09 May 2019 01:30:03 +0000
Message-ID: <61152.c490709021@nixpkgs.nixlore.dev>
In-Reply-To: <61152@nixpkgs.nixlore.dev>
References: <61152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61152#issuecomment-490709021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes just seem to bundle the snapcast server with the `Dockerfile`[0]

[0]: https://github.com/jaedb/Iris/compare/3.37.0...3.37.1

So these changes appear innocuous to me since it states
```
This is the most reliable way to get audio out of a Docker instance.
```
