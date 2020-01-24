From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Fri, 24 Jan 2020 05:12:24 +0000
Message-ID: <75755.c577993977@nixpkgs.nixlore.dev>
In-Reply-To: <75755@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#issuecomment-577993977
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All references to python end up as absolute paths after the fixup phase, so a wrapper ends up unnecessary.
