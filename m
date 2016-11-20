From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc response fix
Date: Sun, 20 Nov 2016 00:31:57 +0000
Message-ID: <20561.c261749637@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561#issuecomment-261749637
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging.

@shlevy I suppose backticks could be escaped as well.  Is that what you mean?  I can't think of anything else that would be a problem.  When reading a response file, gcc interprets ', ", \, but not $, `.
