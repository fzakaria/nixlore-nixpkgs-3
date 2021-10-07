From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 07 Oct 2021 10:06:42 +0000
Message-ID: <76484.c937646144@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-937646144
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone working on this issue?
I just tested `firefox` 92.0 vs `firefox-bin` 92.0 in a VM and deleted `~/.mozilla` and `~/.cache/mozilla`,
the results were like so:
- firefox-bin: 100-110
- firefox: 80-90
