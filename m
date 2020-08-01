From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 01 Aug 2020 17:10:55 +0000
Message-ID: <79370.c667561069@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-667561069
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil worked with me yesterday to get this PR patched onto my `nixpkgs` install (I am running NixOS 20.09 on a Pinebook Pro). I used it to patch in a single `dtbo` file and it worked as expected applying only to the specific context I cared about.
