From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Sun, 30 Oct 2022 08:28:20 +0000
Message-ID: <53631.c1296166029@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-1296166029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, we can use lists instead. From `man configuration.nix` and search for `sessionVariables`: `The value of each session variable can be either a string or a list of strings. The latter is concatenated, interspersed with colon characters.`. Perfect!
