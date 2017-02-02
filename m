From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Thu, 02 Feb 2017 21:07:06 +0000
Message-ID: <22354.c277083966@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-277083966
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the end of the day, It adds confusion to search both services.dbus.packages and config.system.path. If we have services.dbus.packages, why even look into config.system.path ? You may want a package in the system path and another in dbus config.
