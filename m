From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Mon, 15 Oct 2018 21:28:21 +0000
Message-ID: <48207.c430020073@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#issuecomment-430020073
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DIzFer I'm closing this as the incompatibility is now a build error. I think adding docs for profiles is still worth pursuing, however. Please feel free to ping me if you want to work on that, I have a rough draft for a section on the hardened profile.
