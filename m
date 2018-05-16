From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: fix up broken paths
Date: Wed, 16 May 2018 14:15:10 +0000
Message-ID: <40591.c389534222@nixpkgs.nixlore.dev>
In-Reply-To: <40591@nixpkgs.nixlore.dev>
References: <40591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40591#issuecomment-389534222
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg: Thank you for your fix! This works for me:

openat(AT_FDCWD, "/tmp/mpackxerput", O_RDWR|O_CREAT|O_EXCL, 0644) = 4
