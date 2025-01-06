From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.GitPython: set path to git executable
Date: Mon, 06 Jan 2025 13:50:05 +0000
Message-ID: <41844.c2573152161@nixpkgs.nixlore.dev>
In-Reply-To: <41844@nixpkgs.nixlore.dev>
References: <41844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41844#issuecomment-2573152161
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli do you remember the motivation for this change? This makes my development environment and my built application behave differently, since I need to populate `PATH` for one, but not for the other.
