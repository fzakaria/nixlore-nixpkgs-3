From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: libpng-1.2.57: 1 advisory
Date: Wed, 02 Oct 2019 21:48:13 +0000
Message-ID: <70106.c537696026@nixpkgs.nixlore.dev>
In-Reply-To: <70106@nixpkgs.nixlore.dev>
References: <70106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70106#issuecomment-537696026
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/glennrp/libpng/blob/libpng12/CHANGES#L2935 the issue was fixed in 1.2.58 (https://www.securityfocus.com/bid/109269 does not list 1.2.57 as vulnerable, not sure whether that's relevant). 

Proposed fix for unstable: #70286
