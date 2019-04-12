From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Fri, 12 Apr 2019 08:06:16 +0000
Message-ID: <59293.c482480371@nixpkgs.nixlore.dev>
In-Reply-To: <59293@nixpkgs.nixlore.dev>
References: <59293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293#issuecomment-482480371
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark 
In the future please add comments to the special code, what is the merit of the code. So people even years after would know what that code was about. And so they would be able to reason about the whole codebase they see. And so also see the merit of that special code particularly in the code base scope.

You also can use TODO (mark point for the future work), NOTE, FIXME (code that is for the time being and needs to be rewritten), HACK (hacking, working around the upstream code). These are the most standardized tags that everyone understands.

I do also supply the date of the comment in ISO format:
```nix
# NOTE: 2019-04-12: This is because ...
```

Making a status and date in front of eyes makes it easier even for me myself to review my own code.
If comment is from `2019-2018` - no need to bother - it is probably still true, if `2010` - you know you need to review it.
