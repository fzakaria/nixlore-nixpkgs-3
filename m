From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: Add support for USB redirection
Date: Tue, 30 Jul 2019 10:27:00 +0000
Message-ID: <53202.c516361529@nixpkgs.nixlore.dev>
In-Reply-To: <53202@nixpkgs.nixlore.dev>
References: <53202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53202#issuecomment-516361529
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, any USB device that you don't need on your host. In my case, it was a signature pad, but as it turns out, it cannot be RDP forwarded, even with the native Microsoft mstsc client.
A USB thumbdrive would probably be good enough for testing
