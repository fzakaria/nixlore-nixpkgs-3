From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash sources /etc/bashrc
Date: Mon, 22 Apr 2024 18:27:33 +0000
Message-ID: <16907.c2070553773@nixpkgs.nixlore.dev>
In-Reply-To: <16907@nixpkgs.nixlore.dev>
References: <16907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16907#issuecomment-2070553773
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buffet: yes, an issue dedicated to this problem, with the details about how you have determined this is caused by the `/etc/bashrc` being read.

It sounds like there is a problem indeed with what you were observing, but the solution is unlikely to be "prevent bash from reading `/etc/bashrc`" outright, but more likely related to its less-than-hermetic invocation elsewhere.

It could also be some other more nuanced issue with your system configuration, so precise steps in reproduction would be really helpful.

(Do ping me, and cross-reference this issue.)
