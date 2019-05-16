From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 16 May 2019 20:06:15 +0000
Message-ID: <60646.c493213136@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#issuecomment-493213136
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, people can indeed include this module. My reason for suggesting inclusion was knowing how important it is to break down patches into something that can get merged before they rot or the submitter runs out of steam. But of course the approach I suggested might not be workable. :)

One reason to add an option for such an experimental feature, though, would be to increase discoverability. I only found this PR because I'm taking a random walk through the repo; who else might be out there who could try this and report back if only they knew about it? Would the additional feedback justify giving people a sharp edge to play with?
