From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Mon, 20 May 2019 14:44:28 +0000
Message-ID: <61746.c494017759@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-494017759
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could put this to the wiki but I'm still in favor of fixing this by default for our users; why not fix upstream now and drop the fix later when we have something proper in place? I just don't see any serious disadvantages given even Debian a11y team didn't seem to have big objections. Generally fixing upstream bugs and stacking additional patches is what distros do, provided they also report it upstream.

On May 20, 2019 3:48:49 PM GMT+03:00, worldofpeace <notifications@github.com> wrote:
>Latest traction to fix this issue upstream appears to be
>https://gitlab.freedesktop.org/pulseaudio/pulseaudio/merge_requests/10
>from gazing at that debian bug thread. Though that does nothing for the
>networking issue.
>
>It seems arch users use
>https://aur.archlinux.org/packages/pulseaudio-bluetooth-a2dp-gdm-fix/
>so perhaps if we want to have this we can put it in the wiki adapted so
>it's trivial to get working in NixOS?
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-493972894

--
Nikolay.
