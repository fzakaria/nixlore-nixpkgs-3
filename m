From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DO NOT MERGE] teamviewer service: fix PID file warning
Date: Wed, 08 Aug 2018 21:38:02 +0000
Message-ID: <44764.c411560902@nixpkgs.nixlore.dev>
In-Reply-To: <44764@nixpkgs.nixlore.dev>
References: <44764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44764#issuecomment-411560902
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, after more testing I found that sometimes service can't be started after this change.
