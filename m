From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.CoLoR: 1.4.0 -> 1.7.0
Date: Thu, 23 Jan 2020 15:22:55 +0000
Message-ID: <78253.c577729131@nixpkgs.nixlore.dev>
In-Reply-To: <78253@nixpkgs.nixlore.dev>
References: <78253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78253#issuecomment-577729131
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated version won’t build with Coq < 8.8. Please either fix the `compatibleCoqVersions` attribute or keep older versions of CoLoR for older versions of Coq.
