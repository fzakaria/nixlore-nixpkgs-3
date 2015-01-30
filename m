From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Fri, 30 Jan 2015 10:57:51 +0000
Message-ID: <5197.c72184924@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72184924
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it run just a gorm executable, or needs some lib etc.? If it's just an executable, then forget about gorm in project center. The user will eventually install gorm and will be IN PATH for projectcenter.
