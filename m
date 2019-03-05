From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Tue, 05 Mar 2019 16:02:20 +0000
Message-ID: <50486.c469737002@nixpkgs.nixlore.dev>
In-Reply-To: <50486@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#issuecomment-469737002
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas 

1. There's another PR with a probably more correct approach to enabling vaapi: https://github.com/NixOS/nixpkgs/pull/56794. I didn't actually mean to push the non-Ozone stuff to this branch, I'll try to get this a bit more organized soon. I haven't managed to get Ozone + Vaapi working yet (actually haven't gotten vaapi tested as working by itself yet either).

2. I don't really understand vaapi/vdpau well enough to understand if I need both. Would this be for NVIDIA users that don't have a vaapi impl? I was under the impression there was some sort of vaapi-vdpau compatibility layer that they could use? If you can give me some more hints here I can dig in.
