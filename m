From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 20:35:50 +0000
Message-ID: <24133.c288210209@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288210209
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looking at strace logs: 5.8.0 loaded a platform plugin from my system environment and predictably crashed then.

Yeah, I had a feeling about something like that. The disclaimer that should come with Qt-based applications on NixOS is like the standard FCC disclaimer "this device may not produce harmful impurities, but it must accept any impurities." I should really find a way to block off the system profile entirely...
