From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Fri, 15 Feb 2019 09:14:29 +0000
Message-ID: <55807.c463963850@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-463963850
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan are dmask and fmask directory permission mask and file permission mask?
@ivan the options list should not be separated by commas `,`.
@ivan the mounted drives are read-only. Is this intentional? i.e. can I change the permissions or is this a filesystem driver limitation?
