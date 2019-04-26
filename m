From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kproperty,kreport,kexi: 3.1.0 -> 3.2.0
Date: Fri, 26 Apr 2019 05:52:35 +0000
Message-ID: <60050.c486934786@nixpkgs.nixlore.dev>
In-Reply-To: <60050@nixpkgs.nixlore.dev>
References: <60050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60050#issuecomment-486934786
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, don't think so re:breakage-- quick grep suggests kreport and kproperty are only used in calligra (long since broken) and this package, kexi.  So maybe they should be all upgraded together, yes! :).
