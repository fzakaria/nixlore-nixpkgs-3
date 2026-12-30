From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vulkan-tools: fix runtime library loading and vkcubepp on Wayland, add mock driver output and test
Date: Wed, 30 Dec 2026 15:25:25 +0000
Message-ID: <605492.r6562452773@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492#pullrequestreview-6562452773
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you swap the cmakeFlags to use lib.cmakeBool, lib.cmakeFeature as part of the modernize commit?
