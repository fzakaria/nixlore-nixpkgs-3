From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: pam_systemd: Failed to connect to system bus
Date: Thu, 02 Jun 2016 09:00:07 +0000
Message-ID: <15911.c223234984@nixpkgs.nixlore.dev>
In-Reply-To: <15911@nixpkgs.nixlore.dev>
References: <15911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15911#issuecomment-223234984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's indeed very similar. Turned out my boot filesystem type was incorrect, so it wouldn't mount it during startup. When I fixed that (changed it to "auto"), the issue disappeared.
