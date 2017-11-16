From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Thu, 16 Nov 2017 03:13:26 +0000
Message-ID: <31700.c344802599@nixpkgs.nixlore.dev>
In-Reply-To: <31700@nixpkgs.nixlore.dev>
References: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-344802599
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One manifestation of this issue is emacs failing to load the user's configuration with the error message:
```
Error (initialization): User USERNAME has no home directory
```

(posting this here in case people try to search for this error message)
