From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Fri, 09 Jan 2026 05:05:40 +0000
Message-ID: <63489.c3727209792@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-3727209792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

baloo is a userland service managed by KDE, not systemd. Unless we overwrite the KDE defaults and mess with peoples existing configs, I don't think there is much we can do.

This is a general problem with baloo performance which needs to be fixed by upstream.

For me it worked pretty well to only index files and exclude the directories where I store my development work (git repos, compile artifacts, etc.)
