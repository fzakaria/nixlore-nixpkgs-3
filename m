From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: disable amazonImage
Date: Thu, 24 Dec 2026 12:34:07 +0000
Message-ID: <606298.c8033043674@nixpkgs.nixlore.dev>
In-Reply-To: <606298@nixpkgs.nixlore.dev>
References: <606298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606298#issuecomment-8033043674
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in vmTools.runInLinuxVM and not my issue. Probably shitload of other channel blocking stuff broken. Merging this is probably a mistake. I don’t have time to further root cause but I expect this to not be the only thing that is fucked
