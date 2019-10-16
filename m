From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Wed, 16 Oct 2019 01:05:45 +0000
Message-ID: <71091.c542466167@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-542466167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli CMake package contains `FindGTK2` module with hardcoded paths and fixing it would also fix packages depending on that module. I am not sure where we would find a person to patch that module though. Especially since only some fringe ancient projects will benefit from the fix.
