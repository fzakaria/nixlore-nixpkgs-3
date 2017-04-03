From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: init at 4.1.7
Date: Mon, 03 Apr 2017 14:40:05 +0000
Message-ID: <24385.c291163510@nixpkgs.nixlore.dev>
In-Reply-To: <24385@nixpkgs.nixlore.dev>
References: <24385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24385#issuecomment-291163510
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens I think I have completed the task... in terms of building and installing F# 4.1.7. Though I cannot understand why [it fails](https://s3.amazonaws.com/archive.travis-ci.org/jobs/218083287/log.txt). It seems the build script is trying to build some dotNet packages with using this F# and it fails (but I noticed that it is using old version of mono - 4.0.x).

Please advice how should I proceed from now.
