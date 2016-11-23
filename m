From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 13:17:07 +0000
Message-ID: <20639.c262510026@nixpkgs.nixlore.dev>
In-Reply-To: <20639@nixpkgs.nixlore.dev>
References: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639#issuecomment-262510026
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, curl with HTTP/2 works fine from an EC2 instance. But maybe that's also dependent on the window size.
