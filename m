From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-chrootenv: add /etc/os-release from host
Date: Sat, 03 Oct 2015 19:38:37 +0000
Message-ID: <10205.c145281284@nixpkgs.nixlore.dev>
In-Reply-To: <10205@nixpkgs.nixlore.dev>
References: <10205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10205#issuecomment-145281284
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yes, the applications are lied to anyway indeed. Your solution is strictly better than now I think; let's leave it as is then (disclaimer: I don't have any info on how applications actually use `os-release`). Thanks!
