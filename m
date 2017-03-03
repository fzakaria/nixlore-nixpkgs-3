From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron-module: Add fcron user. Fixes #23320
Date: Fri, 03 Mar 2017 15:56:15 +0000
Message-ID: <23413.c283991533@nixpkgs.nixlore.dev>
In-Reply-To: <23413@nixpkgs.nixlore.dev>
References: <23413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23413#issuecomment-283991533
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean I would think it would be safer to run as user than root. I set the package to run as user too instead of root

Sent from my iphone

On Mar 3, 2017, 9:54 AM -0600, Joachim F. <notifications@github.com>, wrote:
>
> Safer than what? Daemon users are typically added as system users, not ordinary logins.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23413#issuecomment-283991158), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL76mpJUCTBo7PzXjW9q07YXU3sjWUks5riDfRgaJpZM4MRtou).
>
>
>
