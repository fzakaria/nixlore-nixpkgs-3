From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Thu, 30 Apr 2020 08:56:14 +0000
Message-ID: <86281.c621705656@nixpkgs.nixlore.dev>
In-Reply-To: <86281@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#issuecomment-621705656
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure I'll give this a try tomorrow. Thanks for the ping.

Thanks. I've moved them from `nativeBuildInputs` to `buildInputs`. If it doesn't work, maybe also try with them in `nativeBuildInputs`.
