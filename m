From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kresd: Unified listen declarations
Date: Fri, 27 Dec 2019 15:00:59 +0000
Message-ID: <75803.r336793315@nixpkgs.nixlore.dev>
In-Reply-To: <75803@nixpkgs.nixlore.dev>
References: <75803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75803#pullrequestreview-336793315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks; I looked properly now and I like it.  `listenPlain` naming: I couldn't immediately find a precedent for this; on the other hand `interfaces` is used for some other servers.  _Maybe_ we shouldn't make `interfaces` deprecated, as it seems more standard currently.  Anyway, no other feedback has gathered here, so let me accept this as-is for now.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
