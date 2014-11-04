From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDevelop: Add some propagatedUserEnvPkgs dependencies.
Date: Tue, 04 Nov 2014 17:12:21 +0000
Message-ID: <4737.c61677049@nixpkgs.nixlore.dev>
In-Reply-To: <4737@nixpkgs.nixlore.dev>
References: <4737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4737#issuecomment-61677049
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some clarification, these are for:
- kate: The text editor component, KDevelop doesn't start without it.
- konsole: The embedded terminal.
- kde_runtime: The welcome screen, uses Plasma libs.
- oxygen_icons: Lots of icons not found elsewhere.

It's a shame we have to add these to the profile for KDevelop to pick them up though.
