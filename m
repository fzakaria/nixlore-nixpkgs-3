From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Fri, 16 Apr 2021 06:29:20 +0000
Message-ID: <55370.c820943983@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-820943983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are potentially even more instances.. If a service has a user without a group it also runs as nogroup.
