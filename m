From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-shell, gnome-tweak-tool: Don't propagate python
Date: Wed, 22 Feb 2017 09:12:18 +0000
Message-ID: <22937.c281611726@nixpkgs.nixlore.dev>
In-Reply-To: <22937@nixpkgs.nixlore.dev>
References: <22937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22937#issuecomment-281611726
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagating anything seems to me like a bad idea. Maybe propagating build inputs solved some issue in the past, not sure, but I'd definitely like for builds to be as predictable as possible; propagating build inputs is too invisible for my taste.
