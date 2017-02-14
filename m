From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable static libs
Date: Tue, 14 Feb 2017 18:52:13 +0000
Message-ID: <22726.c279799087@nixpkgs.nixlore.dev>
In-Reply-To: <22726@nixpkgs.nixlore.dev>
References: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726#issuecomment-279799087
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make another output for `static`! Heavy-duty numerical computing uses static linking because it frees a register and reduces TLB pressure.
