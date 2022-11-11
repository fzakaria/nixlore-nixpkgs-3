From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.input-overlay: init at 5.0.0
Date: Fri, 11 Nov 2022 14:07:01 +0000
Message-ID: <87521.c1311734187@nixpkgs.nixlore.dev>
In-Reply-To: <87521@nixpkgs.nixlore.dev>
References: <87521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87521#issuecomment-1311734187
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is missing a compatible version for OBS27 based on the new multi-version support added with upgrade to OBS28 in master -> https://github.com/univrsal/input-overlay/releases/tag/v5.0.0 (possibly irrelevant because of https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311738150)

Built and tested against #200639
