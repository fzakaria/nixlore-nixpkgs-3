From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: build without the appliance
Date: Wed, 27 Feb 2019 11:42:23 +0000
Message-ID: <56448.c467830799@nixpkgs.nixlore.dev>
In-Reply-To: <56448@nixpkgs.nixlore.dev>
References: <56448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56448#issuecomment-467830799
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems then the default for vagrant should be set back to false?

Sent from my iPhone

> On Feb 27, 2019, at 01:38, Elis Hirwing <notifications@github.com> wrote:
>
> @samueldr Vagrant depends on it and fails to build on current unstable and presumably 19.03 as well. See #55656.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
