From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Fri, 05 Mar 2021 14:13:09 +0000
Message-ID: <77971.c791444231@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-791444231
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still a problem that the nix daemon will make the system unresponsive during heavy builds, unlike other services that consume high CPU load like boinc in my experience.
