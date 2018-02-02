From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Fri, 02 Feb 2018 19:02:56 +0000
Message-ID: <33685.c362675393@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-362675393
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it doesn't run for me either (xorg doesn't load up), here are the relevant logs:
```
Linux 4.9.79 #1-NixOS SMP Wed Jan 31 11:55:57 UTC 2018
86_64 GNU/Linux
```

modinfo:
https://gist.github.com/Mounium/f832bb3e0e9a63ba499a0fb82d5dc5c5

relevant journalctl log:
https://gist.github.com/Mounium/19a124b4f42c820f5c04474e0bc0e4d0
