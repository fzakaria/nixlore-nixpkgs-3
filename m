From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Franz will not start with grsec
Date: Sat, 19 Nov 2016 12:24:13 +0000
Message-ID: <20539.c261710949@nixpkgs.nixlore.dev>
In-Reply-To: <20539@nixpkgs.nixlore.dev>
References: <20539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20539#issuecomment-261710949
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It most likely needs `paxmark m` on the relevant binary. Ideally, you'd patch or change the build to prevent it from triggering the PaX exception but that is often difficult.
