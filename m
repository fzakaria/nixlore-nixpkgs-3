From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Sat, 03 Feb 2018 15:38:38 +0000
Message-ID: <33787.c362823338@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#issuecomment-362823338
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @emmanuelrosa, I don't really have a good plan there. I was thinking about:
 1. [x] providing some usage instructions in the package's expression -- which I just did with this [diff](https://github.com/vidbina/nixpkgs/blob/83cabc95ef7f3096f7ab8256b27df26a08460bbb/pkgs/applications/misc/digitalbitbox/default.nix#L18-L37)
 2. [ ] issuing a PR to the NixOS documentation to make a mention of Digital Bitbox and the install procedure
 2. [ ] issuing a request for change to the [Digital Bitbox Linux installation page](https://digitalbitbox.com/start_linux) in order to add NixOS-specific instructions
 3. [ ] embedding a notification or warning on an attempt to just install the software package (I'm clueless as to how I would go about this)
 4. [ ] writing a blog post about it (but discoverability on this option is low, hence it is the last resort)

I think option 1 suffices for now, wouldn't you agree? I don't see a good place where I could make a note of this in the NixOS docs and the Digital Bitbox linux installation page is relatively distro agnostic. Not sure they want to start venturing down that road where they'll have to keep and maintain installation instructions for different distros.

Which options do you have mind that I haven't listed yet?
