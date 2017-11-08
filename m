From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of invalid `buildPhases` argument
Date: Wed, 08 Nov 2017 11:51:08 +0000
Message-ID: <31390.c342795040@nixpkgs.nixlore.dev>
In-Reply-To: <31390@nixpkgs.nixlore.dev>
References: <31390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31390#issuecomment-342795040
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes sense. Should I remove all the usages of the phases argument where possible then? (IIRC many of them skip the fixup phase as well)

> On 8. Nov 2017, at 11:45 AM, Robin Gloster <notifications@github.com> wrote:
>
> I'd prefer removing them, as apparently running the other phases causes no harm and all of these are missing the fixupPhase which should always be included IMHO
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
