From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 17 Dec 2015 15:16:28 +0000
Message-ID: <11557.c165480593@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-165480593
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra This particular PR is about changing the copyright line to 

```
Copyright (c) 2003-2015 The NixOS and nixpkgs authors
```

or

```
Copyright (c) 2003-2015 Eelco Dolstra and the NixOS and nixpkgs authors
```

at your discretion.

This change will be required before Google can commit patches to this project.  We do not need an AUTHORS file and so we can further discuss creating such a file in another issue.
