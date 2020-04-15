From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 15 Apr 2020 09:30:19 +0000
Message-ID: <84189.c613928387@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613928387
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but even locking a version won’t solve the issue: since it is in a completely separate directory, someone may inadvertently upgrade it and not notice he broke peertube by doing it...

One could set a version tag like the url example I linked to, to avoid accidental upgrades.
