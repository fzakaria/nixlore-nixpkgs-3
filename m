From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Default builder fixes
Date: Sun, 30 Jun 2013 07:59:24 +0000
Message-ID: <554.c20243745@nixpkgs.nixlore.dev>
In-Reply-To: <554@nixpkgs.nixlore.dev>
References: <554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554#issuecomment-20243745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this again, fixed the case when e.g. /lib is a link to another store path, and pushed. Reopen if you still feel this was wrong (it no longer seemed to me so and I got no reply in a long time).
