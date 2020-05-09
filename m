From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.28.0 -> 3.31.0 (security, backport)
Date: Sat, 09 May 2020 06:43:34 +0000
Message-ID: <78321.c626116697@nixpkgs.nixlore.dev>
In-Reply-To: <78321@nixpkgs.nixlore.dev>
References: <78321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78321#issuecomment-626116697
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport this update because it would break too much. Marking it as insecure nearly marks the whole of Nixpkgs as unusable, so that's no option either. The only real options we have is creating patches, or leaving it exposed. Given 19.09 is EOL either of the last two is fine.
