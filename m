From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sat, 10 Nov 2018 19:56:14 +0000
Message-ID: <50179.c437615839@nixpkgs.nixlore.dev>
In-Reply-To: <50179@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#issuecomment-437615839
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you make "javaSupport" an arg here? Just to emphasize that you really don't need jdk with R anyway - we can just enable it by default on all other platforms.
