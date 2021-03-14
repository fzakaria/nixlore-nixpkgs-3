From: "rubenvannieuwpoort" <rubenvannieuwpoort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Sun, 14 Mar 2021 16:53:05 +0000
Message-ID: <24311.c798940271@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-798940271
X-GitHub-Login: rubenvannieuwpoort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `programs.ssh.askPassword = "";` disables this and reverts git to use the terminal to ask for the password.

Maybe this is obvious for people with more knowledge of how NixOS works under the hood, but I also had to restart for this to take effect.
