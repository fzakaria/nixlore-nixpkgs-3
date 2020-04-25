From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Sat, 25 Apr 2020 15:40:39 +0000
Message-ID: <84117.c619398001@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-619398001
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the package and switched to using system provided libraries when possible, according to logs and compile time this is working well. Tested Mario Odyssey and some homebrew games with this updated version, seems to be working flawlessly.

It still clones the system provided libraries as externals, but I'm not sure of a good way around that.
