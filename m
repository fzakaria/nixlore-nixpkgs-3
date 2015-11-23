From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 18:02:27 +0000
Message-ID: <10952.c159013168@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159013168
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not, but we are testing to make sure that doesnt happen.
On Mon, Nov 23, 2015 at 9:37 AM Audrius Butkevicius <
notifications@github.com> wrote:

> Are you pointing GOPATH at Godeps?
> If not, why? I wouldn't be surprised if it will fail to build at some
> point someone changes some API we are using.
>
> If you are pointing it at godeps, you shouldn't have any issues regardless
> of the version
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159006240.
