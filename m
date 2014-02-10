From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 20:45:23 +0000
Message-ID: <1725.c34680141@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34680141
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new git-annex version committed in 30e1186 now automatically installs git and lsof in the user profile it's been installed in, too. That's not a real fix for this issue, but it alleviates the problem a little bit.
