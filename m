From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagickBig: mark as broken
Date: Fri, 08 Mar 2019 09:37:57 +0000
Message-ID: <55634.c470866201@nixpkgs.nixlore.dev>
In-Reply-To: <55634@nixpkgs.nixlore.dev>
References: <55634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55634#issuecomment-470866201
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because, for example, generating thumbnails from PDFs is broken in redmine.
Replace `imagemagickBig` with `imagemagick` and `ghostscript`.

Fixing `zbar`, the other pkg that has `imagemagickBig` as a dependency, will only be possible for the binary, not for the lib.
