From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: Failed to execute lsb_release
Date: Sun, 02 Dec 2018 18:54:05 +0000
Message-ID: <51321.c443532424@nixpkgs.nixlore.dev>
In-Reply-To: <51321@nixpkgs.nixlore.dev>
References: <51321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51321#issuecomment-443532424
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 that might be an option here, but generally there might be projects that won't care, so supporting lsb_release would be good. Steam also don't detects the OS, but no idea how they try to detect it.

I will ask upstream.
