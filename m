From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] NFS improvements
Date: Tue, 31 Jan 2017 23:47:38 +0000
Message-ID: <22303.c276530837@nixpkgs.nixlore.dev>
In-Reply-To: <22303@nixpkgs.nixlore.dev>
References: <22303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22303#issuecomment-276530837
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is version 2 of the patchset. I have updated more packages and moved to new configuration structure that is recommended by upstream (they also removed environment variables support from their systemd services).

NFSv3 still works on my local network.
