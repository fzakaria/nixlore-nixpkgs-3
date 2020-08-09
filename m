From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 09 Aug 2020 09:25:16 +0000
Message-ID: <87369.r463857783@nixpkgs.nixlore.dev>
In-Reply-To: <87369@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#pullrequestreview-463857783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should be two commits:
```
urserver: init at 3.6.0.745
nixos/urserver: init
```
the autoPatchelfHook makes the `wrapProgram` unnecessary
