From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sat, 29 Dec 2018 19:59:22 +0000
Message-ID: <53051.c450516285@nixpkgs.nixlore.dev>
In-Reply-To: <53051@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#issuecomment-450516285
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the wrapper actually necessary (i.e. did this issue break something)? If so, we should make sure it won't break in the future. If `0.7` comes from the version, we can generate it from the version with `lib.version.minor` and `lib.version.patch`.
