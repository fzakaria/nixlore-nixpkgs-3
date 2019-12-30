From: "schwen" <schwen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d fatal error on startup
Date: Mon, 30 Dec 2019 21:38:12 +0000
Message-ID: <71752.c569803854@nixpkgs.nixlore.dev>
In-Reply-To: <71752@nixpkgs.nixlore.dev>
References: <71752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71752#issuecomment-569803854
X-GitHub-Login: schwen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have/had same error. the workaroud you mentioned was the solution for me. 
as a quickfix just use 
`export JAVA_TOOL_OPTIONS="-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true"`
