From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clementine bugfix and enhancements
Date: Sun, 17 Aug 2014 16:06:07 +0000
Message-ID: <3624.c52426508@nixpkgs.nixlore.dev>
In-Reply-To: <3624@nixpkgs.nixlore.dev>
References: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624#issuecomment-52426508
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have clementine installed through Nixpkgs on a non-NixOS system? I ask because on NixOS, gstreamer plugins are detected through the user's profile. This has the advantage that clementine doesn't have to be rebuilt whenever the plugins change.
