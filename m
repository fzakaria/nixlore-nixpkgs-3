From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg{_3_4,_4,-full}: updates
Date: Sat, 19 Jan 2019 16:16:48 +0000
Message-ID: <52444.r194361277@nixpkgs.nixlore.dev>
In-Reply-To: <52444@nixpkgs.nixlore.dev>
References: <52444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52444#pullrequestreview-194361277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only problem I see is `ffmpeg-full` on darwin, but that seems [failing even worse on master](https://hydra.nixos.org/job/nixpkgs/trunk/ffmpeg-full.x86_64-darwin), so let's not block on that now.  I re-verified builds on the two linux platforms locally.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
