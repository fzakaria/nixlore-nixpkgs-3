From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldoc: init at 1.9
Date: Wed, 26 Aug 2015 03:37:42 +0000
Message-ID: <9448.c134810363@nixpkgs.nixlore.dev>
In-Reply-To: <9448@nixpkgs.nixlore.dev>
References: <9448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9448#issuecomment-134810363
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. At runtime I am getting this:

```
Fatal: Failed to locate libclang library. cldoc depends on libclang for parsing sources, please make sure you have libclang installed.
libclang.so: cannot open shared object file: No such file or directory. To provide a path to libclang use Config.set_library_path() or Config.set_library_file().
```

What package provides libclang.so?
