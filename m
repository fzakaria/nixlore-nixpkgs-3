From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Chromium "set as default" not including wrapper
Date: Mon, 03 Nov 2014 17:00:06 +0000
Message-ID: <4370.c61509970@nixpkgs.nixlore.dev>
In-Reply-To: <4370@nixpkgs.nixlore.dev>
References: <4370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-61509970
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easy way is to use a non-absolute path in the .desktop file, i.e. `Exec=firefox`. This also ensures that after an upgrade, the new Firefox will be invoked.
