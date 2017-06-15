From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliza: init at 1.29.2
Date: Thu, 15 Jun 2017 17:57:45 +0000
Message-ID: <26352.c308820611@nixpkgs.nixlore.dev>
In-Reply-To: <26352@nixpkgs.nixlore.dev>
References: <26352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26352#issuecomment-308820611
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've added the note, and at the same time changed the package from deb to rpm-based, as that was recommended upstream. Also, bumped to next version which resulted in more dependencies, so I reformatted the wrapProgram part a bit.
