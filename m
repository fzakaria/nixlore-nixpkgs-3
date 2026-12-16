From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlite: 3.54.1 -> 3.55.0, improve version handling
Date: Wed, 16 Dec 2026 14:49:22 +0000
Message-ID: <603045.c7774783505@nixpkgs.nixlore.dev>
In-Reply-To: <603045@nixpkgs.nixlore.dev>
References: <603045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603045#issuecomment-7774783505
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the expectation on backporting this? Trying to determine if #602903 will need to be backported.

unsure. supposedly CVE-2026-119586 is fixed by this release, but we had already backported patches for that. happy to hear other thoughts; no strong opinions in any direction from our side. we have backported non-patch sqlite updates before for security fixes.
