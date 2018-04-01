From: "rebeka-catalina" <rebeka-catalina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 12:19:28 +0000
Message-ID: <38285.c377782871@nixpkgs.nixlore.dev>
In-Reply-To: <38285@nixpkgs.nixlore.dev>
References: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285#issuecomment-377782871
X-GitHub-Login: rebeka-catalina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2018.04.01, Daiderd Jordan wrote:
> If you look at the nix-info output in the description you can see there are 2 channels on the system.

I know and I wondered about it, because if I do a nix-channel --list
as root it shows only one - if I do it as user, it also shows only on
and in both scenarios with the same result - so both show the
unstable.
