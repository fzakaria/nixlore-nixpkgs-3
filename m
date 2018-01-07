From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-ldap3: doCheck = false
Date: Sun, 07 Jan 2018 07:08:52 +0000
Message-ID: <33008.c355804454@nixpkgs.nixlore.dev>
In-Reply-To: <33008@nixpkgs.nixlore.dev>
References: <33008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33008#issuecomment-355804454
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to disable all checks or can we simply remove the offending check? Also, please put in a comment in the commit why either all checks or a specific check is disabled.
