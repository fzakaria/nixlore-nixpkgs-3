From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: Segfault on startup
Date: Wed, 06 Jan 2016 14:14:41 +0000
Message-ID: <12138.c169332757@nixpkgs.nixlore.dev>
In-Reply-To: <12138@nixpkgs.nixlore.dev>
References: <12138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12138#issuecomment-169332757
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer as @vcunat says a rebuild switch should do it after you apply the patch.
Which card do you have btw @matthiasbeyer? If that patch makes it in to unstable it likely will include the update to the driver itself because the update I have here compiles with gcc5.
The update drops support for HD5000 and HD6000 cards unfortunately.
