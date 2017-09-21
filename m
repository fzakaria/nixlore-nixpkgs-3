From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HPLIP: Fix PostScript printers, installed utilities
Date: Thu, 21 Sep 2017 16:18:33 +0000
Message-ID: <29616.c331207639@nixpkgs.nixlore.dev>
In-Reply-To: <29616@nixpkgs.nixlore.dev>
References: <29616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29616#issuecomment-331207639
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx Someone made this change to hplip-15.09, it may have been you! That's what this change was based on, I just streamlined it a little by emulating `wrapPythonPrograms` instead of calling it. (Actually, `wrapPythonPrograms` only works on directories now, so I should probably backport this.)
