From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Fri, 05 Jun 2020 07:47:36 +0000
Message-ID: <72367.c639317113@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-639317113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, maybe this is actually the same behavior we have on unstable. I really don't understand what causes it to load a wrong configuration file. `prosodyctl` is actually wrapped to include a `--config` parameter.
