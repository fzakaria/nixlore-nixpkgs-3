From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monodevelop will not run
Date: Wed, 13 Jul 2016 07:40:29 +0000
Message-ID: <16844.c232279892@nixpkgs.nixlore.dev>
In-Reply-To: <16844@nixpkgs.nixlore.dev>
References: <16844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16844#issuecomment-232279892
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #16909 should fix the issue. The library paths in the wrapper were wrong since some packages have been split into multiple outputs.

Feedback welcome.
