From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consoletools: copy utils to bin
Date: Fri, 29 Apr 2016 02:38:21 +0000
Message-ID: <15050.c215614128@nixpkgs.nixlore.dev>
In-Reply-To: <15050@nixpkgs.nixlore.dev>
References: <15050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15050#issuecomment-215614128
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on master, the installing profile does not have access to the binaries because they’re not copied to the correct directory.
