From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 06:47:25 +0000
Message-ID: <2582.c44079527@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44079527
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I added lots more config stuff. I tested this on a bare system, and it starts the ZNC process. Here's what I added to my configuration.nix file.

```
services.znc = {
  enable = true;
  user = "znc";
  createUser = true;
  extraFlags = "--debug";
};
```

Should I squash these commits?
