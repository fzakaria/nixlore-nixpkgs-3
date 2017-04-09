From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No cursor themes in Xfce
Date: Sun, 09 Apr 2017 19:35:34 +0000
Message-ID: <21442.c292807516@nixpkgs.nixlore.dev>
In-Reply-To: <21442@nixpkgs.nixlore.dev>
References: <21442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21442#issuecomment-292807516
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taohansen the error suggests you didn't enter it right,
it's environment.profileRelativeEnvVars
not environment.variables.profileRelativeEnvVars.

On Sun, Apr 9, 2017 at 9:19 PM, taohansen <notifications@github.com> wrote:

> @ambrop72 <https://github.com/ambrop72> "error: The option value
> environment.variables.profileRelativeEnvVars' in/etc/nixos/configuration.nix'
> is not a string or list of strings."
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21442#issuecomment-292806461>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACgTse7EKMcBoM8R008PWXWvnyfe6VIBks5ruS8qgaJpZM4LWZXD>
> .
>
