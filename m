From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Mon, 13 Nov 2017 01:50:34 +0000
Message-ID: <31574.c343788827@nixpkgs.nixlore.dev>
In-Reply-To: <31574@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#issuecomment-343788827
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails only on Darwin, when trying to execute an empty script with `#!/bin/sh` shebang.
