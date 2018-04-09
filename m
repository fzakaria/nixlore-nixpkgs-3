From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Mon, 09 Apr 2018 00:25:15 +0000
Message-ID: <37741.c379595320@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-379595320
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sddm translation files are apparently in the system

Those files are present, but not installed. They should find their way into `/run/current-system/sw/share` to be effective.
