From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reclassify printer drivers erroneously marked as GPL
Date: Sat, 23 Feb 2019 08:03:49 +0000
Message-ID: <56218.c466627435@nixpkgs.nixlore.dev>
In-Reply-To: <56218@nixpkgs.nixlore.dev>
References: <56218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56218#issuecomment-466627435
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Brother retains any and all copyrights to the Software. In no case this Agreement shall be construed to assign or otherwise transfer from Brother to User any copyrights or other intellectual property rights to whole or any part of the Software.
> 
> Brother grants User a non-exclusive license: to reproduce and/or distribute (via Internet or in any other manner) the Software. Further, Brother grants User a non-exclusive license to modify, alter, translate or otherwise prepare derivative works of the Software and to reproduce and distribute (via Internet or in any other manner) such modification, alteration, translation or other derivative works for any purpose.

Source: EULA on downloading the LPR printer drivers on Brother website

This doesn't sound like an unfree license to me, but IANAL.

The CUPS filter includes a GPLv2 header as well as a `Copying` file is included which contains the GPLv2 license.
