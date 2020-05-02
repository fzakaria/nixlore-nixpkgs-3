From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Sat, 02 May 2020 16:43:18 +0000
Message-ID: <86581.c622981422@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-622981422
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning: my multiseat knowledge is almost 10 years old and comes from a time before `loginctl` and `seatctl` were considered usable for the most part... everything was managed through `xorg.conf` and `kdm`/`gdm` configuration files.

@akamaus you're right in that most people probably want persistent settings. On NixOS ideally we would want to declaratively configure multiseat through `configuration.nix` instead of imperatively through `loginctl`, but it would be nice if `logintl` still worked (though the results were ephemeral).
