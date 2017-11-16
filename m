From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtetrinet: init at 0.7.11
Date: Thu, 16 Nov 2017 02:31:05 +0000
Message-ID: <31688.c344796197@nixpkgs.nixlore.dev>
In-Reply-To: <31688@nixpkgs.nixlore.dev>
References: <31688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31688#issuecomment-344796197
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect the authors of pull requests to explain why git revision is not the tag with the version, especially when it differs from the tag with the version; but in this case it seems somewhat acceptable.

For posterity: The reason is because gtetrinet hasn't been actively maintained since about a decade ago, and some fixes we need (like https://github.com/GNOME/gtetrinet/commit/717dc612a884011ec1c0e838db1c9c51b9e533c6) happened in the last few years but never made it into a new release version.
