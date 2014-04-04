From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Try to get virtualbox opengl support to work
Date: Fri, 04 Apr 2014 23:27:33 +0000
Message-ID: <1608.c39621106@nixpkgs.nixlore.dev>
In-Reply-To: <1608@nixpkgs.nixlore.dev>
References: <1608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1608#issuecomment-39621106
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By setting the `LD_LIBRARY_PATH` to virtualbox I get: `(EE) AIGLX error: vboxvideo does not export required DRI extension` which seems to be a very well known error.
