From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: use wrapper for scripts and add mpris script
Date: Wed, 18 Jul 2018 17:40:34 +0000
Message-ID: <43632.c406015076@nixpkgs.nixlore.dev>
In-Reply-To: <43632@nixpkgs.nixlore.dev>
References: <43632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43632#issuecomment-406015076
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice touch with the wrapper script.

I wonder if we should make `mpv-with-scripts` into a function instead? `mpv.WithScripts [ mpvScripts.mpris ]`
