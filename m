From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure postgresql-9.3 with support for the ossp-uuid module
Date: Wed, 29 Jan 2014 09:39:34 +0000
Message-ID: <1621.c33569130@nixpkgs.nixlore.dev>
In-Reply-To: <1621@nixpkgs.nixlore.dev>
References: <1621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1621#issuecomment-33569130
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build libossp-uuid:

```
building path(s) `/nix/store/9dn32pvhd7a2gxdh4fvbv1m63vk3x8w9-uuid-1.6.2.tar.gz'

trying ftp://ftp.ossp.org/pkg/lib/uuid/uuid-1.6.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0                                                                                                               
curl: (7) Failed connect to ftp.ossp.org:21; Connection refused                                                                                                                              
error: cannot download uuid-1.6.2.tar.gz from any mirror
```
