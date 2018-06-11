From: "aexoxea" <aexoxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: default to Gnome
Date: Mon, 11 Jun 2018 09:06:38 +0000
Message-ID: <41797.c396174497@nixpkgs.nixlore.dev>
In-Reply-To: <41797@nixpkgs.nixlore.dev>
References: <41797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41797#issuecomment-396174497
X-GitHub-Login: aexoxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a very new NixOS user who has yet to contribute here, so please weight the below accordingly.

Coming from an Arch background, it was nice to have access to a graphical environment (and particularly a graphical browser and partitioner) to do the installation. Being a KDE user, it was also nice to see my favourite DE.

However, I could have done just as well with any DE, since:

- The decision to install NixOS went beyond what DE was used on the install ISO.
- There's only a few applications involved, and the graphical environment is only in use for a comparitively short time (because it's only being used for the installation).
- I have a choice of what DE to install on the target system (and indeed, no DE is installed 'by default' based on what is in the generated `configuration.nix`).
- Some of KDE's tools refuse to run as root anyway (e.g. Dolphin).

I agree that the DE should be both aesthetic and well-functioning. That said, as Plasma 5 is already integrated (and pretty up-to-date) on the current install ISO, wouldn't it be easier to start with improving that with theming/configuration if there are specific concerns?

Also, if there are challenges with integrating updated components to the install ISO, that might be a reason to stick with Plasma 5, since it now offers LTS releases. I couldn't tell after a cursory search whether GNOME has similar; does it?
