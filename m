From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix fetchFromGithub to work with revs that contain '/'
Date: Wed, 14 Jan 2015 16:20:30 +0000
Message-ID: <5769.c69942411@nixpkgs.nixlore.dev>
In-Reply-To: <5769@nixpkgs.nixlore.dev>
References: <5769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5769#issuecomment-69942411
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that `replaceChars` is a very slow function.
