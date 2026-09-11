From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.08.02
Date: Fri, 11 Sep 2026 16:35:03 +0000
Message-ID: <548515.c5637580093@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#issuecomment-5637580093
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260911163503.hyI2SuaDy6Et0uT4xIKSOuadiV6b1TkD07e9QDzgGiE@z>

I tested the build using vulkan-headers from nixpkgs. The build was
successful, and I checked the playback of several videos. As soon as I
clarify a few details, I will submit a commit. If it's still better not to use vulkan-headers from nixpkgs, I'll roll back this commit.

On 9/11/2026 2:17 AM, Sandro wrote:
>
> ***@***.**** commented on this pull request.
>
> ------------------------------------------------------------------------
>
> In pkgs/by-name/qm/qmplay2/sources.nix
> <https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3984329694>:
>
> > @@ -21,13 +21,13 @@
>       let
>         self = {
>           pname = "vulkan-headers";
>
> I would highly prefer using our package for the vulkan headers.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/548515?email_source=notifications&email_token=A2FO2RA54VFEIJ5JDUNB3RL5OMZABA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKMJXGMYTMMJRGU42M4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#discussion_r3984329694>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A2FO2RFHJZZ6GIMS552IQW35OMZABAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUYDINBQGE2TAMJZUF3AE>.
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
