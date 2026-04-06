From: "hoptodesk" <hoptodesk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoptodesk: init at 1.46.99
Date: Mon, 06 Apr 2026 14:26:07 +0000
Message-ID: <495142.c4192781527@nixpkgs.nixlore.dev>
In-Reply-To: <495142@nixpkgs.nixlore.dev>
References: <495142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495142#issuecomment-4192781527
X-GitHub-Login: hoptodesk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260406142607.MBVX1GEvcwv5Ecx7jWoUrfH8NZbGJOj2Q6ZUm84B9-E@z>

> How about building from source?

The build process involves a few steps with platform-specific native dependencies, making a fully reproducible source build non-trivial. We are packaging from the official .deb binary for now, similar to how other complex desktop applications (e.g., Discord, Slack, VS Code) are packaged in nixpkgs. We are open to exploring a source build in the future as the build toolchain matures.
