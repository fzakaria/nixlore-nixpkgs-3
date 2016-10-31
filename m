From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `sound.volumeStep` config option
Date: Mon, 31 Oct 2016 15:55:55 +0000
Message-ID: <20020.c257333693@nixpkgs.nixlore.dev>
In-Reply-To: <20020@nixpkgs.nixlore.dev>
References: <20020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20020#issuecomment-257333693
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had not noticed the addition of `sound.enableMediaKeys` (57ab189e) but IMHO that sort of thing belongs in the desktop environment, not in the global NixOS configuration. It's not even clear how this interacts with e.g. PulseAudio, multiple sound devices, per-application volume settings etc. So let's not add to it.
