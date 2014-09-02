From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Tue, 02 Sep 2014 12:58:57 +0000
Message-ID: <3833.c54147192@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-54147192
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe we should just pass `enableThreading = false` explicitly in the stdenv bootstrap.
