From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Thu, 09 Jan 2020 00:14:11 +0000
Message-ID: <73764.r340225013@nixpkgs.nixlore.dev>
In-Reply-To: <73764@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#pullrequestreview-340225013
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, forgot to add that installShellCompletion is another "package", so it needs to be added to avoid:

```
/nix/store/plcn9z5lzjd9lhij1cj73k2nwxkng4rq-stdenv-linux/setup: line 1309: installShellCompletion: command not found
```
