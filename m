From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Wed, 25 Jan 2017 13:44:40 +0000
Message-ID: <22058.c275110864@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275110864
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, since as I mentioned in the top I also use it for random Nix
packages. What would being a NixOS helper change though? I don't want to
set it on a module level because then I can't control it in a fine-grained
manner.
On Wed, Jan 25, 2017 at 08:43 John Ericson <notifications@github.com> wrote:

> The idea would be to be able to say, in my configuration.nix
>
> Should this be a nixos helper then?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275110524>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP-1nRf0KT8rsh7EHrhsgLXdxOKiRks5rV1FtgaJpZM4LrGoE>
> .
>
