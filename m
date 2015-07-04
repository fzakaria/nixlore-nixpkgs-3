From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vultr: init at 0.1.2
Date: Sat, 04 Jul 2015 11:29:13 +0000
Message-ID: <8532.c118502468@nixpkgs.nixlore.dev>
In-Reply-To: <8532@nixpkgs.nixlore.dev>
References: <8532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8532#issuecomment-118502468
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build because tests fail. It tries to access the network, I think you can disable tests for now.
