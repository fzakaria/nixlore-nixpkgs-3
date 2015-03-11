From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add expression for Brother DS Series scanner driver
Date: Wed, 11 Mar 2015 22:05:38 +0000
Message-ID: <6766.c78382795@nixpkgs.nixlore.dev>
In-Reply-To: <6766@nixpkgs.nixlore.dev>
References: <6766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6766#issuecomment-78382795
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the first point, while we can't automate the fetch due to EULA, we can at least expect the exact file at specific store path. See how OracleJDK is handled which has the same problem.
