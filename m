From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] serf: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 21 Dec 2026 13:34:48 +0000
Message-ID: <603879.c7913772018@nixpkgs.nixlore.dev>
In-Reply-To: <603879@nixpkgs.nixlore.dev>
References: <603879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603879#issuecomment-7913772018
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a question how easy it is to forget to update the metadata if some dependents detect things at runtime and some rely on metadata? For APR it should be fine, but as a universal solution it might be annoying to figure out.
