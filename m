From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: init at 77.0.3865.105
Date: Tue, 29 Oct 2019 11:42:20 +0000
Message-ID: <52352.c547380756@nixpkgs.nixlore.dev>
In-Reply-To: <52352@nixpkgs.nixlore.dev>
References: <52352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52352#issuecomment-547380756
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais: That was just a function of crosvm requiring KVM (that's the linux part) and it shipping with seccomp policies for these two architectures.
