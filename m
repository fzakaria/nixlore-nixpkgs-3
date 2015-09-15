From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Tue, 15 Sep 2015 00:16:05 +0000
Message-ID: <9667.c140239186@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-140239186
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason we're not just installing gnu findutils as part of the stdenv? This would mean every platform has the same version...

(Apologies if we're already talking about doing that)
