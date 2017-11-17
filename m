From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Fri, 17 Nov 2017 08:44:00 +0000
Message-ID: <31626.c345180790@nixpkgs.nixlore.dev>
In-Reply-To: <31626@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#issuecomment-345180790
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downsides are a dependency on gperftool and time spent running them,
but you're right they do exercise the code. I'm new to nixos, so is
gperftool a build/test dependency, or will be be transitively fetched by
users when they install i3status-rust?

On Nov 17, 2017 09:24, "Orivej Desh" <notifications@github.com> wrote:

> Well, they exercise the code and they are fast, I don't see downsides in
> enabling them.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/31626#issuecomment-345176820>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AA-GweOxSlwF_8Z1H1bxVRc0AgUKgoALks5s3ULYgaJpZM4QcYlf>
> .
>
