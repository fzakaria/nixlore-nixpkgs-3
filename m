From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Fri, 21 Jun 2013 22:04:46 +0000
Message-ID: <649.c19843441@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19843441
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not moving gallium in drivers is a progress, weston does not report anymore an error about not finding this library.
Remain two problems (at least)
- pam : I have to comment loginuid in /etc/pam.d/login and to run weston-launch as root, this is not normal
- driver : I have to run nouveau instead of nvidia (I think weston does not work at all with nvidia driver, I have to check)
