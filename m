From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Intel Vulkan driver for mesa 12.0.1
Date: Sat, 27 Aug 2016 17:15:11 +0000
Message-ID: <17993.c242929142@nixpkgs.nixlore.dev>
In-Reply-To: <17993@nixpkgs.nixlore.dev>
References: <17993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17993#issuecomment-242929142
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thats where the noob comes in. I dont know, how to test this without rebuilding my system on `staging`/your commit. Or is that the way? Any help is appreciated :)

To test the driver I created this [`shell.nix`](https://gist.github.com/lummax/f64f24c738c1c2369d4126d3b250cc0d) based on https://github.com/NixOS/nixpkgs/pull/14404. `vulkaninfo` should be available with that.

EDIT: Just creating a `nix-shell` based on `staging`, did build, but not use the new `mesa` version. Thats where I gave up.
