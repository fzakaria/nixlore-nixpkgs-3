From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Tue, 12 Feb 2019 06:10:35 +0000
Message-ID: <55520.c462629585@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462629585
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 11 Feb 2019 21:31:41 -0800, Michael Raskin <notifications@github.com> wrote:
> I am not sure anymore if we want to provide the best out of the box experience or the most stable out of the box experience.

"best" is perhaps in need of a clear definition,
to some "best" does mean "stable" :).

IMO "best" certainly includes stability as a leading consideration :).
(especially "best out-of-the-box",
tweaking for features >>> tweaking to not crash)

> A gap where using the latest `intel` driver means that connecting
> projectors to Thinkpad is black magic sounds like an argument for
> `modesetting` by default — maybe with a better list of tradeoffs in
> documentation.

:+1: to documentation being important, either way :).

I think we are agreeing? ^_^

>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462622215Non-text part: text/html
