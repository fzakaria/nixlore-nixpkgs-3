From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/vsftpd: Add virtual users support
Date: Wed, 13 Nov 2019 12:56:31 +0000
Message-ID: <73300.c553392612@nixpkgs.nixlore.dev>
In-Reply-To: <73300@nixpkgs.nixlore.dev>
References: <73300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73300#issuecomment-553392612
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad. I forgot to guard the `pam` section with a condition on whether
the virtual users mode is enabled or not :/

Will send a fix tonight.
