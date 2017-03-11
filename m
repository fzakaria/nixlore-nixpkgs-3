From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution:configure script refers to /usr/bin/file
Date: Sat, 11 Mar 2017 17:27:08 +0000
Message-ID: <23757.c285882522@nixpkgs.nixlore.dev>
In-Reply-To: <23757@nixpkgs.nixlore.dev>
References: <23757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23757#issuecomment-285882522
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should fix it in the default builder, not per package. I think all autonomous configure scripts try to use /usr/bin/file.
