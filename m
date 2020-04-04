From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashi-ui: init at 1.3.8
Date: Sat, 04 Apr 2020 23:41:25 +0000
Message-ID: <84286.c609104850@nixpkgs.nixlore.dev>
In-Reply-To: <84286@nixpkgs.nixlore.dev>
References: <84286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84286#issuecomment-609104850
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h much appreciated for your time. It's my first package and the learning curve is... Curved.

To answer your question about building from source instead. I tried but it requires some yarn packages that aren't in nixpkgs already and the `Makefile` installs them anyway and gave me errors.  While I know this isn't the best approach, it is working and the build is "official" as it's straight from github releases.
