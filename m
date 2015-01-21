From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Wed, 21 Jan 2015 09:06:17 +0000
Message-ID: <5878.c70805022@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70805022
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I think nobody installs gstreamer plugins. In fact they are usually dependencies of programs. This may or may not be bad. I wonder who didn't install all plugins in other distros, for example.
2. This is an ugly hack that in my opinion should never hit git master.

The actual solution is certainly not perfect, and however it's a general issue of nix. If we want to make gstreamer plugins "installable" then we have to think about another solution.
