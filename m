From: "kevroletin" <kevroletin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parity-ui fails to start
Date: Tue, 16 Oct 2018 08:42:00 +0000
Message-ID: <48483.c430152508@nixpkgs.nixlore.dev>
In-Reply-To: <48483@nixpkgs.nixlore.dev>
References: <48483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48483#issuecomment-430152508
X-GitHub-Login: kevroletin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to install `parity-ui` from the `master` *(rev da46be3ae56)* branch like this:
```
git clone https://github.com/NixOS/nixpkgs.git ~/nixpkgs-unstable
nix-env -iA nixos.firefox -f ~/nixpkgs-unstable
```
And got the same results.

I forgot to mention that once I added `gtk3` as a runtime dependency I got not only an error message into a console but also a dialog box saying "An error occured while fetching parity." with some addition info about `parity-ui` version.
