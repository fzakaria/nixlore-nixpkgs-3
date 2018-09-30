From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 30 Sep 2018 07:42:12 +0000
Message-ID: <47159.c425701733@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-425701733
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been following the discussion, and wonder: do we know how well this module will handle upgrades? If I understand https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424913980 correctly, upgrading currently requires manual intervention, which would be unfortunate for NixOS. Would it be possible to automate it, or at least enforce the package version through `stateVersion` so that things don't break on upgrades?
