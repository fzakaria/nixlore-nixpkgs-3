From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Sun, 01 Dec 2024 05:16:31 +0000
Message-ID: <81418.c2509577749@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2509577749
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and others leads me to believe that this is based on an outdated Kali tooling list from years ago that hasn't been updated to get with the times.

As I mentioned, this is based on the [Kali Metapackages](https://www.kali.org/docs/general-use/metapackages/), which do not have every single package. They only track ones that are installed by those metapackages. If you would like to contribute to the tracker the time and effort to track every single kali package that isn't in those metapackages, you're welcome to, but I do not have the time or energy to do so.

Also, if you had seen the repo, you'd see that I've updated the kali packages list [a week ago](https://github.com/pyrox0/arewehackersyet/commit/ff2381aebc6b8deac8bc43fa6cb5d385daaedc5e), and the lack of updates was why I adopted the tracker in the first place. Feel free to ask kali to add more packages to those metapackages, though!
