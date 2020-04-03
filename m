From: "bhougland18" <bhougland18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] babashka: 0.0.71 -> 0.0.78
Date: Fri, 03 Apr 2020 12:37:13 +0000
Message-ID: <83776.c608409642@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776#issuecomment-608409642
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with this course of action.  This is my first commit and I really
don't know where to go from here as I don't understand why it is failing.

On Fri, Apr 3, 2020 at 6:14 AM Benjamin Andresen <notifications@github.com>
wrote:

> I would really like to see the latest babashka in NixOS, I would like to
> propose the following:
>
> I resubmit a new PR, basically re-doing #83886
> <https://github.com/NixOS/nixpkgs/pull/83886> with the, I think, proper
> location of pkgs/development/interpreters/clojure/babashka.nix, based on
> master. I would use this PR's meta.description and meta.longDescription.
>
> This PR has all its commits removed sans adding @bhougland18
> <https://github.com/bhougland18> to the maintainer list which can get
> merged then.
> Then I will add @DerGuteMoritz <https://github.com/DerGuteMoritz>,
> @bhougland18 <https://github.com/bhougland18> & myself to the maintainers
> of this package in my new PR, so we can all keep an eye on new releases,
> graalvm updates affecting the package, etc.
>
> Can we agree on this course of action @AndersonTorres
> <https://github.com/AndersonTorres> and @bhougland18
> <https://github.com/bhougland18>?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83776#issuecomment-608353044>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AGZANCAT6HZWOGLJ2V7JW33RKWZJJANCNFSM4LWS3FTA>
> .
>
