From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: move docs to correct location
Date: Tue, 11 Jun 2019 10:49:08 +0000
Message-ID: <62442.c500789230@nixpkgs.nixlore.dev>
In-Reply-To: <62442@nixpkgs.nixlore.dev>
References: <62442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62442#issuecomment-500789230
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Try `env LIBGL_DRI3_DISABLE=true FreeCAD` --- see here: https://forum.freecadweb.org/viewtopic.php?t=28054  I have the same problem with amdgpu.
