From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a device specified in a fileSystem entry will crash the system
Date: Wed, 24 Jun 2026 17:25:10 +0000
Message-ID: <20353.c4791921656@nixpkgs.nixlore.dev>
In-Reply-To: <20353@nixpkgs.nixlore.dev>
References: <20353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20353#issuecomment-4791921656
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I have `systemd.enableEmergencyMode = false;` on all my configs nowadays. Maybe we should change the default?
