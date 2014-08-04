From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: revert to sysconfdir=/etc. Closes #3453
Date: Mon, 04 Aug 2014 18:47:43 +0000
Message-ID: <3461.c51100712@nixpkgs.nixlore.dev>
In-Reply-To: <3461@nixpkgs.nixlore.dev>
References: <3461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3461#issuecomment-51100712
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's going to build the glibc cve fix in one evaluation, and fontconfig in another. That means it will rebuild things twice :(
