From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Wed, 31 Jul 2019 22:48:10 +0000
Message-ID: <65391.c517050759@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#issuecomment-517050759
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unity Hub on Linux is the recommended way to launch Unity itself, which is compiled for Ubuntu (not an appimage). I have an FHS env for this at https://github.com/leo60228/dotfiles/blob/master/unityenv.nix (ignore the hack in runScript).
