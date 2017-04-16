From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.11.1 -> 3.15
Date: Sun, 16 Apr 2017 21:22:59 +0000
Message-ID: <24915.c294375076@nixpkgs.nixlore.dev>
In-Reply-To: <24915@nixpkgs.nixlore.dev>
References: <24915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24915#issuecomment-294375076
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, look at the fix — you probably have a global `/usr/bin/env` which can be accessed unless sandboxing is used. Well, you can enable sandboxing by default on your system if you prefer (purer/more reproducible builds, somewhat longer initialisation of a build with many dependencies)
