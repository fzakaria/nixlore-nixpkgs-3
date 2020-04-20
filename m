From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Mon, 20 Apr 2020 22:00:57 +0000
Message-ID: <83072.c616834319@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-616834319
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mvn2nix also chokes on kurento, because of https://github.com/NixOS/mvn2nix-maven-plugin/issues/15.

I couldn't get bbb-html5 to work with node2nix, because of fibers, but didn't spend that much time on that.
