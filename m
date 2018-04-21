From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Sat, 21 Apr 2018 17:41:22 +0000
Message-ID: <30881.c383315588@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383315588
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that I have no simple solution siche since it seems that your Gemfile
itself had a hard version lock... Any chance you could remove that line
from it?

On Sat, 21 Apr 2018, 18:13 Maximilian Güntner, <notifications@github.com>
wrote:

> @manveru <https://github.com/manveru>
>
> Thanks for the hint with wrappedRuby. However this still gives me
>
> /nix/store/l3lbs5jfxg215hxnvi5rlf3ymyxzf2xf-bundler-1.14.6/lib/ruby/gems/2.4.0/gems/bundler-1.14.6/lib/bundler/runtime.rb:40:in `block in setup': You have already activated bundler 1.16.1, but your Gemfile requires bundler 1.14.6. Prepending `bundle exec` to your command may solve this. (Gem::LoadError)
>
> Do you have a working development derivation that works w/ the current
> master/unstable and bundix?
>
> Also +1 to @mkaito <https://github.com/mkaito> - but priorities tend to
> shift if you happen to use "big bad stuff" yourself.
>
> @globin <https://github.com/globin> 👀
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-383309631>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAANs-qqmjRPUposfKkyPVUkWktF4-mmks5tq1qYgaJpZM4QJuia>
> .
>
