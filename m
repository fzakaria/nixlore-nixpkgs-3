From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rea: 7.1.0 -> 7.2.0
Date: Sun, 20 Dec 2026 19:07:48 +0000
Message-ID: <601512.c7892753928@nixpkgs.nixlore.dev>
In-Reply-To: <601512@nixpkgs.nixlore.dev>
References: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512#issuecomment-7892753928
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor @maxbrunet Thanks, both! I switched to `installAgentSkills` and put the bundled skill in `$out`. I also added Bash, Fish, and Zsh completions in a separate commit. The package already removes the incomplete Frida binding.
