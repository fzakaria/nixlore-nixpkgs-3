From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Fri, 23 Dec 2016 11:18:19 +0000
Message-ID: <20658.c268975731@nixpkgs.nixlore.dev>
In-Reply-To: <20658@nixpkgs.nixlore.dev>
References: <20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658#issuecomment-268975731
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got some progress, thanks for the hint. I've added CoreText in a few places until the configure scripts did detect it. `gtk-demo` as well as `pygtk-demo` did now show the fonts. Hope I manage to wrap my findings up in a PR or some commits.

I've changed cairo and pango currently, not yet sure though if both changes are needed.
