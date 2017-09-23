From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sat, 23 Sep 2017 06:22:25 +0000
Message-ID: <29675.c331614116@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331614116
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the latter as well. Maybe I will take a crack at OracleJDK9 this weekend...I feel like writing/updating packages helps build my paltry DevOps skills.

The build looks exactly the same as before I added that `packageOverride`. It prompts me to download 141 then fails because 141 couldn't be built.
