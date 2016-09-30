From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Fri, 30 Sep 2016 11:43:50 +0000
Message-ID: <18689.c250724512@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-250724512
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of this patch is superseded by f94ea048. I've rebased it; let's not include this in release (it haven't been tested and gives us only `nosuid` in `/run` which is nice but not _so_ nice to be hasty.
