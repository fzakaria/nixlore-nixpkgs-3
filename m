From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Fri, 10 Mar 2017 00:16:24 +0000
Message-ID: <23661.c285529117@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285529117
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why can't `dhparams-init` simply be guarded by an `enable` option?
