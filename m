From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serf: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 21 Dec 2026 14:27:41 +0000
Message-ID: <603879.c7915414250@nixpkgs.nixlore.dev>
In-Reply-To: <603879@nixpkgs.nixlore.dev>
References: <603879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603879#issuecomment-7915414250
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is a question how easy it is to forget to update the metadata if some dependents detect things at runtime and some rely on metadata? For APR it should be fine, but as a universal solution it might be annoying to figure out.

I'd envision this to come with a passthru test similar to `testers.hasPkgConfigModules`, checking if the config script (still) exists and the shebang is correctly patched. But I definitely don't have the drive or bandwidth to pick that up right now :)
