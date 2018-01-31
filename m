From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual/options-to-docbook: remove string escaping
Date: Wed, 31 Jan 2018 20:00:54 +0000
Message-ID: <34469.c362052941@nixpkgs.nixlore.dev>
In-Reply-To: <34469@nixpkgs.nixlore.dev>
References: <34469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34469#issuecomment-362052941
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We suspect that the escaping was added because `builtins.toXML` at some point maybe didn't escape strings correctly?

@edolstra or @nbp: Do you remember why that was added in the first place?
