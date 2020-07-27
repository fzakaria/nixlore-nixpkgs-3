From: "kylegentle" <kylegentle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.create-react-app doesn't work
Date: Mon, 27 Jul 2020 23:24:15 +0000
Message-ID: <88712.c664688191@nixpkgs.nixlore.dev>
In-Reply-To: <88712@nixpkgs.nixlore.dev>
References: <88712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88712#issuecomment-664688191
X-GitHub-Login: kylegentle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @calbrecht, do you have any guidance on a more idiomatic and long-term solution? Or thoughts on others we can loop in to help? There are lots of people using React, so I'm sure getting it working smoothly would be a win for adoption.

I'm still fairly new to Nix, so I'm not sure what our options are outside of your suggestion for a local override, or submitting a PR upstream in create-react-app to ensure proper permissions.
