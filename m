From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garden-runc: init at 1.17.1
Date: Mon, 06 May 2019 15:50:04 +0000
Message-ID: <60071.c489670991@nixpkgs.nixlore.dev>
In-Reply-To: <60071@nixpkgs.nixlore.dev>
References: <60071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60071#issuecomment-489670991
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Very interesting* - I wonder if this could ever lead to cloudfoundry in nixpkgs...

On that note, I realize this originated from a concourse PR, but I'd argue that `pkgs/development/tools/continuous-integration` isn't *really* the right place for this package - I think it's most common use is with cloudfoundry. `applications/networking/cluster`? `tools/virtualization`?
