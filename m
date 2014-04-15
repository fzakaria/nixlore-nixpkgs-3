From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Permit cups to build also on darwin
Date: Tue, 15 Apr 2014 10:11:18 +0000
Message-ID: <2274.c40465401@nixpkgs.nixlore.dev>
In-Reply-To: <2274@nixpkgs.nixlore.dev>
References: <2274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2274#issuecomment-40465401
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I'm still having trouble building cups on Darwin, so I don't think this pull request is good enough yet.  I'm now getting:

```
configure: error: Run 'sudo mkdir -p /usr/local/include/sandbox' and 'sudo touch /usr/local/include/sandbox/private.h' to build CUPS.
```
