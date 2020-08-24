From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers can depend on arbitrary systemd services
Date: Mon, 24 Aug 2020 05:12:02 +0000
Message-ID: <82102.c678907557@nixpkgs.nixlore.dev>
In-Reply-To: <82102@nixpkgs.nixlore.dev>
References: <82102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-678907557
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you elaborate?

On 24 August 2020 12:18:15 GMT+10:00, Silvan Mosberger <notifications@github.com> wrote:
>Wouldn't it be better to make naming deterministic, such that
>`systemd.services.*.{requires,after}` can be used directly?
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/82102#issuecomment-678869002

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
