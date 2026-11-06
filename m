From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rubberband: split `dev` output
Date: Fri, 06 Nov 2026 17:36:24 +0000
Message-ID: <583792.c6691282122@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792#issuecomment-6691282122
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106173624.Cn4Ey41XbfV08_jYWGZlENewbXty1GCMhmS21Ee6hCo@z>

> ## :x: `nixpkgs-review` result
>
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))
>
> Command: `nixpkgs-review pr 583792 -p ffmpeg-headless`
> Commit: [`a8461e10bc64f733ec4f69db7e2dd08cdfa07bdb`](https://github.com/NixOS/nixpkgs/commit/a8461e10bc64f733ec4f69db7e2dd08cdfa07bdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8461e10bc64f733ec4f69db7e2dd08cdfa07bdb..pull/583792/head))
> Merge: [`0b67d9821e9b0647a4605ba37aa3b44d445c6fb2`](https://github.com/NixOS/nixpkgs/commit/0b67d9821e9b0647a4605ba37aa3b44d445c6fb2)
>
> Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/42227173507/attempts/1
>
>
> ---
> ### `x86_64-linux`
>
>   :x: 1 package failed to build:
>
>
- ffmpeg-headless
>
>
>

The logs aren't really readable in this form

____

And also quite useless. It spent 3.5 hours of compute only to fail, because gobject-introspection's dependency (god knows which) failed to build.

Not to mention, `ffmpeg-headless` does not even depend on `rubberband`.
