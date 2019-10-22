From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.22.0-r1 -> 3.29.0-r1 + sqlite fix
Date: Tue, 22 Oct 2019 22:46:30 +0000
Message-ID: <71711.c545187981@nixpkgs.nixlore.dev>
In-Reply-To: <71711@nixpkgs.nixlore.dev>
References: <71711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71711#issuecomment-545187981
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is related to: https://github.com/NixOS/nixpkgs/pull/70593 - there is a brief discussion around sqlalchemy and apsw breakage upon sqlite 3.30 update. The [sqlalchemy]( https://github.com/NixOS/nixpkgs/commit/4ca7e3d75f72d901667d18c491df213ee18126ab) fix and the [sqlite 3.30](https://github.com/NixOS/nixpkgs/commit/61017517a34cfd7c542ba8b3a3d19ed8c2c120da) bump are both on staging right now. 

This PR by itself shouldn't cause any breakage and operate just fine with older sqlite versions.
