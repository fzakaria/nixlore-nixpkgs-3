From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Mon, 23 Apr 2018 19:09:59 +0000
Message-ID: <36437.c383688847@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-383688847
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATLAS seems to have some support for ARM64, but maybe building it is complicated.

Frankly, I haven't yet needed to use something where I cared about specific choice of LAS. But sometimes library build systems have interesting preferences (and I forget to revisit the situation when they get better). So, dropping the dependency is fine with me if it builds.
