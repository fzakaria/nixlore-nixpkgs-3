From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Thu, 22 Jan 2015 07:57:03 +0000
Message-ID: <5878.c70983662@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70983662
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong: I would have preferred to discuss this a bit more before a merge, especially with @lethalman, since he wasn't happy about this change (I don't want to end things on a bad note). But it's not like we cannot change things again in the future :-)  (So thanks for the merge.)

I'm still wondering about bringing $GST_PLUGIN_SYSTEM_PATH_1_0 to NixOS, for overall better experience. Thoughts? And nix-env that works in lock-step with nixos-rebuild... but I guess that should be discussed elsewhere :-)
