From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsnapshot module: Pidfile in /run/rsnapshot/
Date: Wed, 11 Feb 2015 13:27:37 +0000
Message-ID: <6302.c73880309@nixpkgs.nixlore.dev>
In-Reply-To: <6302@nixpkgs.nixlore.dev>
References: <6302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6302#issuecomment-73880309
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you actually test this? I'm sure it fails because preStart runs as the rsnapshot user.
