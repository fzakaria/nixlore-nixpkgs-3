From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafmt: 0.6.8 -> 1.3.0
Date: Fri, 15 Dec 2017 08:39:25 +0000
Message-ID: <32442.c351946318@nixpkgs.nixlore.dev>
In-Reply-To: <32442@nixpkgs.nixlore.dev>
References: <32442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32442#issuecomment-351946318
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay then I can also revert back to my script generated build that fetches
all dependencies from maven

On Dec 15, 2017 09:33, "volth" <notifications@github.com> wrote:

I suspect the coursier derivation might need bigger changes in order to be
used in Hydra builds
#25560 <https://github.com/NixOS/nixpkgs/pull/25560>

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub
<https://github.com/NixOS/nixpkgs/pull/32442#issuecomment-351945197>, or mute
the thread
<https://github.com/notifications/unsubscribe-auth/AAkGz7l8Sna87Ha60faoUFLRfSbpV7rWks5tAi7mgaJpZM4Q6yOj>
.
