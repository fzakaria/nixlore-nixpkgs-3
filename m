From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use wrapper for scripts and add mpris script
Date: Wed, 18 Jul 2018 17:47:54 +0000
Message-ID: <43632.c406017254@nixpkgs.nixlore.dev>
In-Reply-To: <43632@nixpkgs.nixlore.dev>
References: <43632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43632#issuecomment-406017254
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried it with both scripts? The manpage is a lie, it throws an error if you separate the scripts with a comma. It seems to work when you give it multiple `--script` options. Maybe open an upstream bug request?
