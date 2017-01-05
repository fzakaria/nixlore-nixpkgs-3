From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio nixos: do not force start pulseaudio.service and use upstream units
Date: Thu, 05 Jan 2017 14:35:54 +0000
Message-ID: <21633.c270657911@nixpkgs.nixlore.dev>
In-Reply-To: <21633@nixpkgs.nixlore.dev>
References: <21633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21633#issuecomment-270657911
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for using upstream definitions if they work. I hope this doesn’t break e.g. zeroconf audio streaming, but I don’t have any time to check unfortunately.
