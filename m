From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v8 and nodejs: paxmark mksnapshot
Date: Thu, 08 Dec 2016 12:10:00 +0000
Message-ID: <20995.c265725732@nixpkgs.nixlore.dev>
In-Reply-To: <20995@nixpkgs.nixlore.dev>
References: <20995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20995#issuecomment-265725732
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit works. I decided to try making nodejs use the v8 nixpkgs
package as it is highly related (nodejs gets killed by pax while building
its internal copy of v8).I'm still trying to figure out this, but the first
commit can be merged. Related: https://github.com/nodejs/node/issues/9861

On Thu, 8 Dec 2016 at 22:07 Graham Christensen <notifications@github.com>
wrote:

> Is this working?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/20995#issuecomment-265725361>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AB2crMmZkjBL39zXNWoucTRp7EdvBx-nks5rF_MFgaJpZM4LHZxo>
> .
>
