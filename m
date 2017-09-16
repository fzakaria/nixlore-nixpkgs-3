From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpi4py: disabling tests
Date: Sat, 16 Sep 2017 09:52:37 +0000
Message-ID: <29427.c329958563@nixpkgs.nixlore.dev>
In-Reply-To: <29427@nixpkgs.nixlore.dev>
References: <29427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29427#issuecomment-329958563
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Timing out because mpi processes can't communicate with each other.

Which could be a real issue, since they need to be able to communicate with each other. The question is then, how come they cannot? Is that because of the sandbox?
