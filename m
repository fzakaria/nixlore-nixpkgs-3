From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Sun, 07 Oct 2018 18:21:32 +0000
Message-ID: <35213.c427674965@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-427674965
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, sage seems to build just fine. I built it separately and it took a looooong time but it was successful. I suppose nox review just errored when julia failed and then it reported every unfinished build also as failed.

So, in my opinion, nox review succeeds in practice and I guess this is ready for review or merge.

@ttuegel You're the maintainer of the package. Do you want to review or who should I ask?
