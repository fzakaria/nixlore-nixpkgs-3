From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Sun, 06 Apr 2014 12:37:34 +0000
Message-ID: <1982.c39667290@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-39667290
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can with `;t;q1`, e.g. `echo foo|sed 's/w//;t;q1'; echo $?` prints 1, while `echo foo|sed 's/f//;t;q1'; echo $?` prints 0.
