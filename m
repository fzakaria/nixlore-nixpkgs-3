From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using Qt Creator: cannot find -lGL
Date: Mon, 17 Aug 2015 19:00:00 +0000
Message-ID: <9300.c131930301@nixpkgs.nixlore.dev>
In-Reply-To: <9300@nixpkgs.nixlore.dev>
References: <9300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9300#issuecomment-131930301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `/run/opengl-driver*` typically isn't available during build-time, I believe. You should link to provided libGL (from `mesa_noglu`).
