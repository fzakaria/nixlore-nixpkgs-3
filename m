From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-whatsapp: 26.11 -> 26.12, use goolm by default
Date: Sat, 19 Dec 2026 17:55:50 +0000
Message-ID: <603306.rc4989163549@nixpkgs.nixlore.dev>
In-Reply-To: <603306.patch.8c6d58e0f912@nixpkgs.nixlore.dev>
References: <603306@nixpkgs.nixlore.dev> <603306.patch.8c6d58e0f912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603306#discussion_r4989163549
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219175550.T_sp-NDinalmFMIZWQIToi2Qn3KrVu1nMXacLQfKLZk@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -70,6 +70,8 @@
>    CLI interface has changed, and coverage files generated before may be rejected.
>    See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
>  
> +- `mautrix-whatsapp` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.

I'd suggest to just leave out the version, this is going to change immediately anyways.
