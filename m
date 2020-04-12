From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 12 Apr 2020 09:58:30 +0000
Message-ID: <85026.c612590810@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-612590810
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for the confusion. My example did not work, because the `callPackages` call in all-packages clobbered it. It now works as expected, but doesn't allow overriding arguments to the whole set, which is what @aanderse wants. I'm working on getting that to work too, but that requires some restructuring...
