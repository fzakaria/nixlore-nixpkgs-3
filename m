From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 15:32:05 +0000
Message-ID: <16654.c275921305@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275921305
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c - You had a comment about the binary cache that I didn't understand. Is the issue that we require gcc in the `buildInputs` and therefore on the system that runs the activation script? Was that not the case for `setuidWrapper` before?
