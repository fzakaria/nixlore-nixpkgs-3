From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3 dependency bloat
Date: Wed, 13 Jan 2016 10:32:07 +0000
Message-ID: <12333.c171249078@nixpkgs.nixlore.dev>
In-Reply-To: <12333@nixpkgs.nixlore.dev>
References: <12333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12333#issuecomment-171249078
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could have a `python34Full` equivalent to `pythonFull`? Or alternatively, put the tcl/tk stuff in a separate output. (Maybe the multiple-outputs branch already does that, @vcunat?)
