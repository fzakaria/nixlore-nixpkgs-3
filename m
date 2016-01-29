From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: init at 0.9.2
Date: Fri, 29 Jan 2016 20:43:55 +0000
Message-ID: <12221.c176961167@nixpkgs.nixlore.dev>
In-Reply-To: <12221@nixpkgs.nixlore.dev>
References: <12221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12221#issuecomment-176961167
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly not in the state it was pushed. Defining `installPhase` overrides calls to normal actions such as `postInstall`, for example.
