From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio.nix: user and group are now pulseaudio
Date: Wed, 06 May 2015 00:17:32 +0000
Message-ID: <7718.c99269837@nixpkgs.nixlore.dev>
In-Reply-To: <7718@nixpkgs.nixlore.dev>
References: <7718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7718#issuecomment-99269837
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can change it back to pulse by modifying the pulseaudio build. I think
that would be preferred in this instance so that we dont have extra users
in /etc/passwd.

On Tue, May 5, 2015, 5:14 PM Lassulus notifications@github.com wrote:

> Lassulus wants to merge 1 commit into NixOS:master from
> Lassulus:my-15.05pre61665.4c01e6d:
> 
> pulseaudio couldn't start in system mode because it was complaining:
> "Failed to find user 'pulseaudio'."
> 
> ## "Failed to find group 'pulseaudio'."
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/7718
> Commit Summary
> - pulseaudio.nix: user and group are now pulseaudio
> 
> File Changes
> - _M_ nixos/modules/config/pulseaudio.nix
>   https://github.com/NixOS/nixpkgs/pull/7718/files#diff-0 (6)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/7718.patch
> - https://github.com/NixOS/nixpkgs/pull/7718.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7718.
