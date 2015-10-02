From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: shared libs must be enabled for new ghcs
Date: Fri, 02 Oct 2015 06:12:48 +0000
Message-ID: <10170.c144934062@nixpkgs.nixlore.dev>
In-Reply-To: <10170@nixpkgs.nixlore.dev>
References: <10170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10170#issuecomment-144934062
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the entire feature because _some_ applications of it don't work seems a bit drastic, no? Many builds will succeed just fine without shared libraries.
