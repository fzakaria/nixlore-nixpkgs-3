From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu 5.37 integration
Date: Mon, 06 May 2013 11:21:45 +0000
Message-ID: <506.c17476633@nixpkgs.nixlore.dev>
In-Reply-To: <506@nixpkgs.nixlore.dev>
References: <506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506#issuecomment-17476633
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scrollback "problem" you describe is the nr 1 FAQ.
http://aperiodic.net/screen/faq

just put this in your .screenrc
termcapinfo xterm\* ti@:te@
and it will use your terminal's scrollback
