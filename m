From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droid-juicer: init at 0.4.3
Date: Thu, 17 Dec 2026 21:09:21 +0000
Message-ID: <603632.c7821039776@nixpkgs.nixlore.dev>
In-Reply-To: <603632@nixpkgs.nixlore.dev>
References: <603632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603632#issuecomment-7821039776
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iclanzan this is just the package itself. It needs also the NixOS module for configuration which will come after the package itself.

What's needed is to specify the `config.toml` file and the `general.extract_path`.

Which device fails for you?
