From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Sat, 25 May 2019 18:29:45 +0000
Message-ID: <61703.c495939010@nixpkgs.nixlore.dev>
In-Reply-To: <61703@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#issuecomment-495939010
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you have tridactyl with the native messenger installed before?

I initially ran into a problem because the user manifest in `~/.mozilla/native-messaging-hosts` overrides the system one (https://github.com/tridactyl/tridactyl/issues/1555).
