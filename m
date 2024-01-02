From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Tue, 02 Jan 2024 15:08:45 +0000
Message-ID: <71283.c1874146964@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-1874146964
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * optimally **solve** https://github.com/NixOS/nixpkgs/issues/6860

I investigated different solutions, and came to this one: https://github.com/NixOS/nixpkgs/pull/277180

I think it might be close to optimal because it works fully transparent for applications and libraries that consume ALSA functionality, but I'm open to differing comments or opinions.
