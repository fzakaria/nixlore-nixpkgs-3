From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd, ocl-icd, vulkan-loader: Remove addOpenGLRunpath where not needed.
Date: Fri, 09 Aug 2019 09:38:31 +0000
Message-ID: <64945.c519854034@nixpkgs.nixlore.dev>
In-Reply-To: <64945@nixpkgs.nixlore.dev>
References: <64945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64945#issuecomment-519854034
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I can't run a test build right now. A simple sanity check like "does glxgears run on an Intel system" should suffice; maybe I can run one on a weekend.
