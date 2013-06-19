From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Wed, 19 Jun 2013 19:13:04 +0000
Message-ID: <649.c19707103@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19707103
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weston issus, late in the buildPhase a grep command (at least the error message if from grep) on libgdm.la.
Moving it from $out to $drivers breaks the compilation process. 

Il will look if I can solve this, at worst with a patch.
