From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sun, 05 Mar 2017 21:42:17 +0000
Message-ID: <23431.c284265253@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284265253
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 that shell script should have been blocking on waitpid(), and should have quit when named died, but all of the evidence i gathered showed it was just hung at the time

something felt very wrong, but i couldn't track down any obvious cause
