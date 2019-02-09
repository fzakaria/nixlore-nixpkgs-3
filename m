From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.45 -> 1.46
Date: Sat, 09 Feb 2019 14:53:31 +0000
Message-ID: <55476.c462050764@nixpkgs.nixlore.dev>
In-Reply-To: <55476@nixpkgs.nixlore.dev>
References: <55476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55476#issuecomment-462050764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting errors along the lines of
```
2019/02/09 15:50:20 ERROR : /: Dir.Stat error: couldn't list files: strconv.ParseInt: parsing "true": invalid syntax
```
when accessing a `rclone mount`ed WebDAV remote.
