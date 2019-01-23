From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Install systemd user unit files
Date: Wed, 23 Jan 2019 04:55:31 +0000
Message-ID: <54480.c456670195@nixpkgs.nixlore.dev>
In-Reply-To: <54480@nixpkgs.nixlore.dev>
References: <54480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54480#issuecomment-456670195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just override the `ExecStart` field in the module.
