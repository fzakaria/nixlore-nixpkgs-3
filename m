From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sun, 12 Jan 2020 20:09:13 +0000
Message-ID: <75561.c573452075@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573452075
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the above requirement regarding libpng, I'm tempted to split ModelSim into its own package. @doronbehar, do you have any idea whether this should present difficulties? As far as I know Quartus just calls the ModelSim executables so as long as we preserve those it should be OK...

Rebased onto the wrong branch, sorry for stressing out poor ofborg.
