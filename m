From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: split output into out, bdf, otb
Date: Sun, 16 Feb 2020 08:10:49 +0000
Message-ID: <80220.c586680058@nixpkgs.nixlore.dev>
In-Reply-To: <80220@nixpkgs.nixlore.dev>
References: <80220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80220#issuecomment-586680058
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just concerned about people who may be using it currently, and made assumptions about the shape of the "out" derivation.

You are right, I've postponed these set of changes to after the feature freeze because it will be breaking to many and the have to be properly documented.
