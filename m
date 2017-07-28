From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Fri, 28 Jul 2017 10:58:04 +0000
Message-ID: <27694.c318623746@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318623746
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not the case, it's just badly named.

See the manual: https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes

On Jul 28, 2017 12:08, "Tuomas Tynkkynen" <notifications@github.com> wrote:

> Are you sure this has any effect? nativeBuildInputs should only have a
> difference when cross compiling.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318614598>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAy0zx-48UuUZHTYCsSKy_RBG7MoXMk-ks5sSbMCgaJpZM4OlrPg>
> .
>
