From: "Yury-Zakharov" <Yury-Zakharov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild results in system shutdown
Date: Fri, 03 Mar 2017 08:43:32 +0000
Message-ID: <23357.c283898242@nixpkgs.nixlore.dev>
In-Reply-To: <23357@nixpkgs.nixlore.dev>
References: <23357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23357#issuecomment-283898242
X-GitHub-Login: Yury-Zakharov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by upgrading gradually. 
From 16.03 Unstable to 16.03 Stable to 16.09 Stable
In my understanding the issue still remains if you are trying to skip several versions when upgrading.
