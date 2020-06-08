From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Mon, 08 Jun 2020 11:53:21 +0000
Message-ID: <77714.c640556454@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-640556454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they have been quite thorough here.

> Of course I understand that we all make mistakes, but @evanjs even explicitly stated in the PR body that this broke Python 2.7 compatibility.

Yes, which is EOL. If users need Python 2.7 variants they need to put in the effort to ensure that keeps working. As I wrote on Discourse there is going to be a lot more breakage the coming weeks due to packages dropping Python 2 support.
