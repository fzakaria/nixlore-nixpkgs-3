From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 konsole terminal isn't working: displaying hundreds of tiny unreadable lines
Date: Wed, 30 Mar 2016 13:13:14 +0000
Message-ID: <13519.c203426061@nixpkgs.nixlore.dev>
In-Reply-To: <13519@nixpkgs.nixlore.dev>
References: <13519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13519#issuecomment-203426061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the default `Arimo` doesn't work so well as a fixed width font. Changing that one in System Settings / Fonts to another one (e.g. monospace) solves it for all applications using terminal part.
